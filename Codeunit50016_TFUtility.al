codeunit 50016 "TF Utility"
{
    procedure ResizeImageViaService(var TempBlob: Codeunit "Temp Blob"; CanvasWidth: Integer; CanvasHeight: Integer; ApiUrl: Text; ApiKey: Text)
    var
        Client: HttpClient;
        Req: HttpRequestMessage;
        Resp: HttpResponseMessage;
        ReqHeaders: HttpHeaders;

        // Manual multipart assembly
        ComposeBlob: Codeunit "Temp Blob";
        ComposeOut: OutStream;
        ComposeIn: InStream;

        // The file we already have in TempBlob
        SrcIn: InStream;

        // Response to TempBlob
        DstOut: OutStream;
        RespIn: InStream;

        Content: HttpContent;
        ContentHdrs: HttpHeaders;

        Boundary: Text;
        CRLF: Text; // <-- regular text variable, not TextConst
        MetaJsonTxt: Text;
        StatusTxt: Text;
        AuthHdr: SecretText;
    begin
        // Line endings to use in multipart
        CRLF := '\r\n';

        // Defaults
        if (CanvasWidth <= 0) or (CanvasHeight <= 0) then begin
            CanvasWidth := 300;
            CanvasHeight := 300;
        end;
        if ApiUrl = '' then
            Error('ApiUrl must be provided.');

        // Prepare request
        Req.Method := 'POST';
        Req.SetRequestUri(ApiUrl);
        Req.GetHeaders(ReqHeaders);
        ReqHeaders.Add('Accept', 'image/jpeg');
        if ApiKey <> '' then begin
            AuthHdr := StrSubstNo('Bearer %1', ApiKey);
            ReqHeaders.Add('Authorization', AuthHdr);
        end;

        // -------- Build multipart body into a temp blob --------
        // Random-ish boundary
        Boundary := '--------------------------' + Format(CreateGuid);

        // Open an OutStream in UTF-8 so WriteText writes proper bytes for headers
        ComposeBlob.CreateOutStream(ComposeOut, TextEncoding::UTF8);

        // Part 1: file header
        ComposeOut.WriteText('--' + Boundary + CRLF);
        ComposeOut.WriteText('Content-Disposition: form-data; name="file"; filename="image.jpg"' + CRLF);
        ComposeOut.WriteText('Content-Type: image/jpeg' + CRLF + CRLF);

        // Part 1: file bytes
        TempBlob.CreateInStream(SrcIn); // original image is in TempBlob
        CopyStream(ComposeOut, SrcIn);
        ComposeOut.WriteText(CRLF);

        // Part 2: meta as JSON
        MetaJsonTxt := StrSubstNo('{"width":%1,"height":%2}', CanvasWidth, CanvasHeight);
        ComposeOut.WriteText('--' + Boundary + CRLF);
        ComposeOut.WriteText('Content-Disposition: form-data; name="meta"' + CRLF);
        ComposeOut.WriteText('Content-Type: application/json; charset=utf-8' + CRLF + CRLF);
        ComposeOut.WriteText(MetaJsonTxt + CRLF);

        // Closing boundary
        ComposeOut.WriteText('--' + Boundary + '--' + CRLF);

        // Turn composed blob into HttpContent
        ComposeBlob.CreateInStream(ComposeIn);
        Content.WriteFrom(ComposeIn);
        Content.GetHeaders(ContentHdrs);
        ContentHdrs.Remove('Content-Type');
        ContentHdrs.Add('Content-Type', StrSubstNo('multipart/form-data; boundary=%1', Boundary));

        Req.Content := Content;

        // Send
        Client.Send(Req, Resp);
        if not Resp.IsSuccessStatusCode() then begin
            StatusTxt := StrSubstNo('HTTP %1 %2', Resp.HttpStatusCode, Resp.ReasonPhrase);
            Error('Image service failed: %1', StatusTxt);
        end;

        // Save response image back into TempBlob
        Clear(TempBlob);
        TempBlob.CreateOutStream(DstOut);
        Resp.Content.ReadAs(RespIn);
        CopyStream(DstOut, RespIn);
    end;

    procedure ReplaceString(String: Text; FindWhat: Text; ReplaceWith: Text) NewString: Text
    begin
        while StrPos(String, FindWhat) > 0 do
            String := DelStr(String, StrPos(String, FindWhat)) + ReplaceWith + CopyStr(String, StrPos(String, FindWhat) + StrLen(FindWhat));
        NewString := String;
    end;

    procedure CheckForUserRole(Role: Code[20]; SuperUser: Boolean): Boolean
    var
        User: Record User;
        AccessControl: Record "Access Control";
    begin
        User.SetRange("User Name", UserId);
        if not User.FindFirst() then
            exit(false);

        AccessControl.SetRange("User Security ID", User."User Security ID");
        if SuperUser then
            AccessControl.SetFilter("Role ID", '%1|%2', Role, 'SUPER')
        else
            AccessControl.SetRange("Role ID", Role);

        exit(not AccessControl.IsEmpty());
    end;
}