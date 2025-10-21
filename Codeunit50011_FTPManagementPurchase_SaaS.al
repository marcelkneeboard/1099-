codeunit 50011 "FTP Management Purchase (SaaS)"
{
    // SaaS-safe replacement for legacy 50011:
    // - No File/Directory/DotNet
    // - Uses Codeunit 50007 "FTP Management (SaaS)" for FTP operations
    // - Works with streams via Temp Blob
    // - Exposes simple purchase-specific helpers + thin FTP wrappers

    SingleInstance = false;

    var
        // Proxy for actual FTP I/O (must be public procedures in 50007)
        FTPMgt: Codeunit "FTP Management (SaaS)";

        // Scratch
        TmpBlob: Codeunit "Temp Blob";
        InS: InStream;
        OutS: OutStream;

        // UI
        Prog: Dialog;

    // ------------------------ PUBLIC PURCHASE HELPERS ------------------------

    procedure ReceivePurchaseEDIDoc()
    var
        Vendor: Record Vendor;
        Files: List of [Text];
        RemoteDir: Text;
        FileName: Text;
    begin
        Vendor.SetRange("EDI Vendor", true);
        if not Vendor.FindSet() then
            exit;

        if GuiAllowed then
            Prog.Open('#1################################');

        repeat
            Vendor.TestField("FTP Site");
            Vendor.TestField("FTP User Name");
            Vendor.TestField("FTP Password");
            Vendor.TestField("EDI Import Path"); // kept for compatibility (not used to write to disk)
            Vendor.TestField("EDI Vendor ID");

            RemoteDir := Vendor."Download Path"; // may be blank

            // 1) List remote files
            Files := FtpListPurchase(Vendor."FTP Site", Vendor."FTP User Name", Vendor."FTP Password", RemoteDir);

            // 2) Pull each file as a stream and hand it off (event) or import yourself
            foreach FileName in Files do begin
                // Skip obvious folders like "Upload"
                if LowerCase(FileName) = 'upload' then
                    continue;

                InS := FtpDownloadPurchaseAsStream(Vendor."FTP Site", Vendor."FTP User Name", Vendor."FTP Password", RemoteDir, FileName);

                if GuiAllowed then
                    Prog.Update(1, StrSubstNo('Downloading %1 for vendor %2…', FileName, Vendor."No."));

                // Example: if XML, you could directly call an XmlPort here.
                // if IsXmlFile(FileName) then
                //     XmlPort.Import(Vendor."EDI Import No.", InS);

                // Default: raise event so the app can decide what to do (import/archive/etc)
                OnPurchaseEdiFileDownloaded(Vendor, RemoteDir, FileName, InS);

                // Optional: Delete/move on FTP after success (requires 50007 to expose delete/move)
                // FtpDeletePurchaseFile(Vendor."FTP Site", Vendor."FTP User Name", Vendor."FTP Password", RemoteDir, FileName);
            end;
        until Vendor.Next() = 0;

        if GuiAllowed then
            Prog.Close();
    end;

    procedure SendPurchaseEDIDoc(VendorNo: Code[20]; RemoteFileName: Text; SourceInStream: InStream)
    var
        Vend: Record Vendor;
    begin
        // Upload a prepared EDI file for a given vendor.
        if not Vend.Get(VendorNo) then
            Error('Vendor %1 not found.', VendorNo);

        Vend.TestField("FTP Site");
        Vend.TestField("FTP User Name");
        Vend.TestField("FTP Password");
        Vend.TestField("Upload Path");

        FTPMgt.FtpUploadStream(
            Vend."FTP Site",
            Vend."FTP User Name",
            Vend."FTP Password",
            Vend."Upload Path",
            RemoteFileName,
            SourceInStream);
    end;

    // --------------------------- FTP THIN WRAPPERS ---------------------------

    procedure FtpListPurchase(Site: Text; User: Text; Pwd: Text; Dir: Text): List of [Text]
    begin
        exit(FTPMgt.FtpList(Site, User, Pwd, Dir));
    end;

    procedure FtpDownloadPurchaseAsStream(Site: Text; User: Text; Pwd: Text; Dir: Text; FileName: Text): InStream
    begin
        exit(FTPMgt.FtpDownloadAsStream(Site, User, Pwd, Dir, FileName));
    end;

    // If you implement these in 50007, you can expose them here too:
    // procedure FtpDeletePurchaseFile(Site: Text; User: Text; Pwd: Text; Dir: Text; FileName: Text)
    // begin
    //     FTPMgt.FtpDeleteFile(Site, User, Pwd, Dir, FileName);
    // end;

    // ------------------------------ UTILITIES --------------------------------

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

    // ------------------------------ EVENTS -----------------------------------

    [IntegrationEvent(false, false)]
    procedure OnPurchaseEdiFileDownloaded(var Vendor: Record Vendor; RemoteDir: Text; FileName: Text; Content: InStream)
    begin
        // Consumers can:
        //  - Import via XmlPort.Import(Vendor."EDI Import No.", Content);
        //  - Persist to a custom "EDI Inbox" table BLOB;
        //  - Decide to delete/move the source file on FTP afterwards.
    end;
}