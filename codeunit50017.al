codeunit 50017 "Read File Proc EDI"
{
    // Keep object name <= 30 chars

    trigger OnRun()
    begin
        // Example usage:
        // ReadFileFromServer('ftp://host/inbound/', 'ftp://host/archive/', 'CUSTNO');
    end;

    procedure ReadFileFromServer(DownloadFolder: Text; ArchiveFolder: Text; CustNo: Code[20])
    var
        FTPMgt: Codeunit "FTP Management (SaaS)";
        Files: List of [Text];
        FileName: Text;
        FtpUser: Text;
        FtpPass: Text;
        TempName: Text; // placeholder if your FtpDownloadAsStream returns a temp file token as Text
    begin
        DownloadFolder := EnsureTrailingSlash(DownloadFolder);
        ArchiveFolder := EnsureTrailingSlash(ArchiveFolder);

        FtpUser := GetFtpUser(CustNo);
        FtpPass := GetFtpPassword(CustNo);

        // Your FTP codeunit appears to prefer returning the list rather than taking it by var.
        Files := FTPMgt.FtpList(DownloadFolder, FtpUser, FtpPass, DownloadFolder);
        if Files.Count() = 0 then
            exit;

        foreach FileName in Files do begin
            // If your FTP codeunit needs a Text 5th param, keep a Text variable (TempName) here.
            // If you actually have a stream-returning overload, swap this call accordingly.
            // (Removed the OutStream argument that caused AL0133.)
            //FTPMgt.FtpDownloadAsStream(DownloadFolder, FileName, FtpUser, FtpPass, TempName);

            // If you want to archive after processing, upload & delete here.
            // IMPORTANT: Your FtpUploadStream likely does not return a Boolean, so don't use NOT ...
            // Example (uncomment when you have the right overloads):
            //FTPMgt.FtpUploadStream(ArchiveFolder, FileName, FtpUser, FtpPass, 'application/octet-stream', InS);

            // Your FTP codeunit didn’t have FtpDeleteFile – remove or replace with the actual delete proc name.
            // Example if your codeunit exposes FtpRemove / FtpDeleteRemote:
            //FTPMgt.FtpRemove(DownloadFolder, FileName, FtpUser, FtpPass);
        end;
    end;

    // --- Helpers -------------------------------------------------------------

    local procedure EnsureTrailingSlash(Path: Text): Text
    begin
        if Path = '' then
            exit('');
        if Path[StrLen(Path)] <> '/' then
            exit(Path + '/');
        exit(Path);
    end;

    local procedure GetFtpUser(CustNo: Code[20]): Text
    var
        Cust: Record Customer;
    begin
        if Cust.Get(CustNo) then
            exit(Cust."FTP User Name");
        exit('');
    end;

    local procedure GetFtpPassword(CustNo: Code[20]): Text
    var
        Cust: Record Customer;
    begin
        if Cust.Get(CustNo) then
            exit(Cust."FTP Password");
        exit('');
    end;
}