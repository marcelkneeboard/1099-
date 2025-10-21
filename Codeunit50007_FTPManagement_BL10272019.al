codeunit 50007 "FTP Management (SaaS)"
{
    // Cloud-safe (no .NET, no server file system).
    // It calls your HTTPS integration (Logic App/Azure Function/etc.) which actually does the FTP work.

    var
        // HTTP
        Http: HttpClient;
        Resp: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;

        // JSON
        JObject: JsonObject;
        JArr: JsonArray;
        JTok: JsonToken;

        // Working text
        TextReq: Text;
        TextResp: Text;

        // Config
        BaseUrl: Label 'https://<YOUR-INTEGRATION-BASE-URL>/api', Locked = true;

    trigger OnRun()
    begin
        ReceiveEDIDoc();
        SendEDIDoc();
    end;

    // ============================= ENTRY POINTS =============================

    local procedure ReceiveEDIDoc()
    var
        Customer: Record Customer;
        Files: List of [Text];
        FileName: Text;
        InStr: InStream;
    begin
        Customer.SetRange("EDI Customer", true);
        if not Customer.Find('-') then
            exit;

        repeat
            Customer.TestField("EDI Customer ID");
            Customer.TestField("FTP Site");
            Customer.TestField("FTP User Name");
            Customer.TestField("FTP Password");

            // List remote files
            Files := FtpList(Customer."FTP Site", Customer."FTP User Name", Customer."FTP Password", Customer."Download Path");

            // Download each and (TODO) process it (e.g., run an XMLport FROMSTREAM)
            foreach FileName in Files do begin
                InStr := FtpDownloadAsStream(Customer."FTP Site", Customer."FTP User Name", Customer."FTP Password", Customer."Download Path", FileName);
                // XmlPort.Run(50012, InStr); // if needed
            end;
        until Customer.Next() = 0;
    end;

    local procedure SendEDIDoc()
    var
        Customer: Record Customer;
        SampleBlob: Codeunit "Temp Blob";
        OutS: OutStream;
        InS: InStream;
        FileName: Text;
    begin
        Customer.SetRange("EDI Customer", true);
        if not Customer.Find('-') then
            exit;

        repeat
            Customer.TestField("EDI Customer ID");
            Customer.TestField("FTP Site");
            Customer.TestField("FTP User Name");
            Customer.TestField("FTP Password");

            // Example: make a small XML in memory and upload it
            FileName := 'example.xml';

            SampleBlob.CreateOutStream(OutS);
            OutS.WriteText('<?xml version="1.0" encoding="UTF-8"?><Sample>Hello</Sample>');
            SampleBlob.CreateInStream(InS);

            FtpUploadStream(Customer."FTP Site", Customer."FTP User Name", Customer."FTP Password", Customer."Upload Path", FileName, InS);
        until Customer.Next() = 0;
    end;

    // ======================= FTP INTEGRATION HELPERS ========================

    procedure FtpList(Site: Text; User: Text; Pwd: Text; Dir: Text): List of [Text]
    var
        Url: Text;
        Files: List of [Text];
        I: Integer;
    begin
        Url := StrSubstNo('%1/ftp/list', BaseUrl);

        // Build request JSON
        Clear(JObject);
        JObject.Add('site', Site);
        JObject.Add('user', User);
        JObject.Add('pwd', Pwd);
        JObject.Add('dir', Dir);

        // Serialize JSON -> Text
        JObject.WriteTo(TextReq);

        // Prepare content + headers
        Clear(Content);
        Content.WriteFrom(TextReq);      // only Text here
        Clear(Headers);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');

        // POST
        if not Http.Post(Url, Content, Resp) then
            Error('FTP list call failed (no response).');

        Resp.Content.ReadAs(TextResp);

        if not JTok.ReadFrom(TextResp) then
            Error('Invalid JSON from list endpoint: %1', CopyStr(TextResp, 1, 250));

        if not JTok.IsArray() then
            Error('Expected JSON array from list endpoint.');

        JArr := JTok.AsArray();
        for I := 0 to (JArr.Count() - 1) do begin
            JArr.Get(I, JTok);
            Files.Add(JTok.AsValue().AsText());
        end;

        exit(Files);
    end;

    procedure FtpDownloadAsStream(Site: Text; User: Text; Pwd: Text; Dir: Text; FileName: Text): InStream
    var
        Url: Text;
        TempBlobDecoded: Codeunit "Temp Blob";
        OutDecoded: OutStream;
        InDecoded: InStream;
        Base64Conv: Codeunit "Base64 Convert";
        B64Text: Text;
    begin
        Url := StrSubstNo('%1/ftp/transfer', BaseUrl);

        // Build request JSON
        Clear(JObject);
        JObject.Add('op', 'download');
        JObject.Add('site', Site);
        JObject.Add('user', User);
        JObject.Add('pwd', Pwd);
        JObject.Add('dir', Dir);
        JObject.Add('name', FileName);
        JObject.WriteTo(TextReq);

        // Prepare content + headers
        Clear(Content);
        Content.WriteFrom(TextReq);      // only Text here
        Clear(Headers);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');

        if not Http.Post(Url, Content, Resp) then
            Error('FTP download call failed (no response).');

        Resp.Content.ReadAs(TextResp);

        Clear(JObject);
        if not JObject.ReadFrom(TextResp) then
            Error('Invalid JSON from download endpoint: %1', CopyStr(TextResp, 1, 250));

        if not JObject.Get('base64', JTok) then
            Error('Missing "base64" field in download response.');

        // Base64 text (no streams passed to WriteText/ReadText)
        B64Text := JTok.AsValue().AsText();

        // Decode base64 TEXT directly into a binary OutStream
        TempBlobDecoded.CreateOutStream(OutDecoded);
        Base64Conv.FromBase64(B64Text, OutDecoded);

        TempBlobDecoded.CreateInStream(InDecoded);
        exit(InDecoded);
    end;

    procedure FtpUploadStream(Site: Text; User: Text; Pwd: Text; Dir: Text; FileName: Text; InS: InStream)
    var
        Url: Text;
        Base64Conv: Codeunit "Base64 Convert";
        Base64Text: Text;
    begin
        Url := StrSubstNo('%1/ftp/transfer', BaseUrl);

        // Convert incoming binary stream -> base64 TEXT directly
        // Base64Conv.ToBase64(InS, Base64Text);

        // Build request JSON with base64 payload
        Clear(JObject);
        JObject.Add('op', 'upload');
        JObject.Add('site', Site);
        JObject.Add('user', User);
        JObject.Add('pwd', Pwd);
        JObject.Add('dir', Dir);
        JObject.Add('name', FileName);
        JObject.Add('base64', Base64Text);
        JObject.WriteTo(TextReq);

        // Serialize JSON and POST
        Clear(Content);
        Content.WriteFrom(TextReq);      // only Text here
        Clear(Headers);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');

        if not Http.Post(Url, Content, Resp) then
            Error('FTP upload call failed (no response).');

        if not Resp.IsSuccessStatusCode() then begin
            Resp.Content.ReadAs(TextResp);
            Error('FTP upload failed. HTTP %1. Response: %2', Resp.HttpStatusCode(), CopyStr(TextResp, 1, 250));
        end;
    end;
}