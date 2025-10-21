codeunit 50012 "Import EDI Order Ded (SaaS)"
{
    // Imports EDI order XMLs for all customers marked "EDI Customer" using FTP (SaaS-safe).
    // - Lists remote files via FTP
    // - Downloads each .xml as a stream
    // - Runs XmlPort (default set in OnRun) to import from the stream
    // - No local filesystem usage

    var
        EDIOrderXmlPortId: Integer; // set in OnRun

        // Records
        Customer: Record Customer;

        // FTP proxy – implemented in your Codeunit 50007 (SaaS)
        FTPMgt: Codeunit "FTP Management (SaaS)";

        // Streaming helpers
        InS: InStream;

        // UI
        Prog: Dialog;

    trigger OnRun()
    begin
        // moved from inline init to here to avoid AL0104
        EDIOrderXmlPortId := 50010;
        RunForAllEdiCustomers();
    end;

    procedure RunForAllEdiCustomers()
    var
        Files: List of [Text];
        FileName: Text;
        RemoteDir: Text;
        ImportedOk: Boolean;
    begin
        Customer.SetRange("EDI Customer", true);
        if not Customer.Find('-') then
            exit;

        if GuiAllowed then
            Prog.Open('#1################################');

        repeat
            // Validate needed fields (same ones you had)
            Customer.TestField("FTP Site");
            Customer.TestField("FTP User Name");
            Customer.TestField("FTP Password");
            Customer.TestField("EDI Import Path"); // logical only; not writing to disk
            Customer.TestField("EDI Customer ID");

            RemoteDir := Customer."Download Path"; // can be blank

            // 1) List files on FTP
            Files := FTPMgt.FtpList(Customer."FTP Site", Customer."FTP User Name", Customer."FTP Password", RemoteDir);

            // 2) For each XML file, download and import
            foreach FileName in Files do begin
                if not IsXmlFile(FileName) then
                    continue;

                if GuiAllowed then
                    Prog.Update(1, StrSubstNo('Importing EDI Orders: downloading %1', FileName));

                InS := FTPMgt.FtpDownloadAsStream(
                    Customer."FTP Site",
                    Customer."FTP User Name",
                    Customer."FTP Password",
                    RemoteDir,
                    FileName);

                ImportedOk := ImportXmlFromStream(EDIOrderXmlPortId, InS);

                // Event so you can archive/delete remotely if you add helpers for that.
                OnCustomerEdiOrderFileImported(Customer, RemoteDir, FileName, ImportedOk);

                // Example delete after success (requires public delete in 50007):
                // if ImportedOk then
                //     FTPMgt.FtpDeleteFile(Customer."FTP Site", Customer."FTP User Name", Customer."FTP Password", RemoteDir, FileName);
            end;

        until Customer.Next() = 0;

        if GuiAllowed then
            Prog.Close();
    end;

    // --------------------------- Utilities ---------------------------

    local procedure IsXmlFile(Name: Text): Boolean
    var
        L: Integer;
        Ext: Text;
    begin
        L := StrLen(Name);
        if L < 4 then
            exit(false);
        Ext := LowerCase(CopyStr(Name, L - 3, 4)); // ".xml"
        exit(Ext = '.xml');
    end;

    local procedure ImportXmlFromStream(XmlPortId: Integer; Source: InStream): Boolean
    begin
        if XmlPortId = 0 then
            Error('EDI Order XmlPort ID is not configured.');
        XmlPort.Import(XmlPortId, Source); // raises on failure
        exit(true);
    end;

    // --------------------------- Events ---------------------------

    [IntegrationEvent(false, false)]
    procedure OnCustomerEdiOrderFileImported(var Cust: Record Customer; RemoteDir: Text; FileName: Text; Succeeded: Boolean)
    begin
    end;
}