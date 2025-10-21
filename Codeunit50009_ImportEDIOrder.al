codeunit 50009 "Import EDI Order"
{
    // SaaS-safe import:
    // - Lists files on FTP via Codeunit 50007 "FTP Management (SaaS)"
    // - Downloads each *.xml into an InStream
    // - Runs XmlPort.Import(Customer."EDI Import No.", InStream)
    // No local filesystem usage.

    var
        Customer: Record Customer;
        Prog: Dialog;

        // FTP proxy codeunit built earlier
        FTPMgt: Codeunit "FTP Management (SaaS)";

        // Working
        Files: List of [Text];
        FileName: Text;
        InS: InStream;
        RemoteDir: Text;

    trigger OnRun()
    begin
        Customer.SetRange("EDI Customer", true);
        if not Customer.Find('-') then
            exit;

        if GuiAllowed then
            Prog.Open('#1################################');

        repeat
            // Validate required setup
            Customer.TestField("FTP Site");
            Customer.TestField("FTP User Name");
            Customer.TestField("FTP Password");
            Customer.TestField("EDI Import Path");  // retained for compatibility (not used locally)
            Customer.TestField("EDI Customer ID");
            Customer.TestField("EDI Import No.");   // XmlPort ID to run

            if GuiAllowed then
                Prog.Update(1, StrSubstNo('Connecting to FTP for %1…', Customer."No."));

            // Decide remote subfolder (Download Path may be blank)
            RemoteDir := Customer."Download Path";

            // Get remote file list
            Files := FTPMgt.FtpList(
                Customer."FTP Site",
                Customer."FTP User Name",
                Customer."FTP Password",
                RemoteDir);

            if GuiAllowed then
                Prog.Update(1, StrSubstNo('Found %1 files. Importing EDI Orders…', Format(Files.Count)));

            // Process only *.xml (case-insensitive)
            foreach FileName in Files do begin
                if IsXmlFile(FileName) then begin
                    // Download to stream
                    InS := FTPMgt.FtpDownloadAsStream(
                        Customer."FTP Site",
                        Customer."FTP User Name",
                        Customer."FTP Password",
                        RemoteDir,
                        FileName);

                    // Import using the XmlPort ID configured on the customer
                    if GuiAllowed then
                        Prog.Update(1, StrSubstNo('Importing %1…', FileName));

                    XmlPort.Import(Customer."EDI Import No.", InS);

                    // Commit per file (mirrors your original behavior)
                    Commit();

                    // NOTE: If you want to archive/delete the file on FTP after success,
                    // we can extend 50007 with FtpDeleteFile or FtpMoveFile and call it here.
                end;
            end;

        until Customer.Next() = 0;

        if GuiAllowed then
            Prog.Close();
    end;

    local procedure IsXmlFile(Name: Text): Boolean
    var
        L: Integer;
        Ext: Text;
    begin
        L := StrLen(Name);
        if L < 4 then
            exit(false);
        Ext := LowerCase(CopyStr(Name, L - 3, 4)); // last 4 chars
        exit(Ext = '.xml');
    end;
}