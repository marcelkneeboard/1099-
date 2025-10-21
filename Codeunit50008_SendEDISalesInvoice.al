codeunit 50008 "Send EDI Sales Invoice"
{
    // Streams each invoice into a Temp Blob, then uploads via Codeunit 50007 "FTP Management (SaaS)".
    // Set the XMLport IDs below to your actual objects. If you don't have a CUL-specific XMLport, leave the CUL ID at 0.

    var
        // XMLport IDs (configure these to your project)
        SalesInvXmlPortId: Integer;        // e.g., 50110
        SalesInvXmlPortIdCUL: Integer;     // e.g., 50111 (or 0 if not used)

        // Records
        Cust: Record Customer;
        SalesInvHeader: Record "Sales Invoice Header";

        // Dialog
        Prog: Dialog;

        // Streaming
        TmpBlob: Codeunit "Temp Blob";
        OutS: OutStream;
        InS: InStream;

        // Helpers
        FileName: Text;

        // External FTP proxy (must have public procedure FtpUploadStream)
        FTPMgt: Codeunit "FTP Management (SaaS)";

    trigger OnRun()
    begin
        SalesInvHeader.SetCurrentKey("Sell-to Customer No.");

        Cust.SetRange("EDI Customer", true);
        if Cust.Find('-') then begin
            if GuiAllowed then
                Prog.Open('#1################################');

            repeat
                // Required setup
                Cust.TestField("EDI Export Doc. Path"); // retained for compatibility
                Cust.TestField("Export Start Date");
                Cust.TestField("FTP Site");
                Cust.TestField("FTP User Name");
                Cust.TestField("FTP Password");
                Cust.TestField("Upload Path");

                SalesInvHeader.SetRange("Sell-to Customer No.", Cust."No.");
                SalesInvHeader.SetRange("EDI Invoice Generated", false);
                SalesInvHeader.SetFilter("Posting Date", '>=%1', Cust."Export Start Date");

                if SalesInvHeader.Find('-') then begin
                    if GuiAllowed then
                        Prog.Update(1, 'Creating EDI Invoice');

                    repeat
                        SalesInvHeader.SetRange("No.", SalesInvHeader."No.");

                        // Export invoice into Temp Blob, then upload
                        ExportInvoiceToBlob(Cust, SalesInvHeader);
                        FileName := BuildFileName(Cust, SalesInvHeader);

                        if GuiAllowed then
                            Prog.Update(1, 'Uploading Invoice to FTP Site');

                        FTPMgt.FtpUploadStream(
                            Cust."FTP Site",
                            Cust."FTP User Name",
                            Cust."FTP Password",
                            Cust."Upload Path",
                            FileName,
                            InS);

                        // Optional: mark as generated
                        // SalesInvHeader.Validate("EDI Invoice Generated", true);
                        // SalesInvHeader.Validate("EDI Invoice Gen. Date", Today);
                        // SalesInvHeader.Modify(true);

                        SalesInvHeader.SetRange("No.");
                    until SalesInvHeader.Next() = 0;
                end;
            until Cust.Next() = 0;

            if GuiAllowed then
                Prog.Close();
        end;
    end;

    procedure SendSingleDoc(var SingleInvHeader: Record "Sales Invoice Header")
    var
        LocalFileName: Text;
    begin
        Cust.Get(SingleInvHeader."Sell-to Customer No.");

        if Cust."Location Code" = '' then
            Error('Customer Location Code not Found.');

        if not Cust."EDI Customer" then
            Error('Customer %1 is not set EDI Customer to TRUE.', Cust."No.");

        if SingleInvHeader."EDI Invoice Generated" then
            if not Confirm(
                 'EDI Invoice has been Generated for %1 on %2. Do you want to recreate it.',
                 false, SingleInvHeader."No.", SingleInvHeader."EDI Invoice Gen. Date")
            then
                exit;

        // Export and upload just this header
        ExportInvoiceToBlob(Cust, SingleInvHeader);
        LocalFileName := BuildFileName(Cust, SingleInvHeader);

        FTPMgt.FtpUploadStream(
            Cust."FTP Site",
            Cust."FTP User Name",
            Cust."FTP Password",
            Cust."Upload Path",
            LocalFileName,
            InS);

        Message('EDI Invoice exported');
    end;

    // ----------------------------- Helpers -----------------------------

    local procedure ExportInvoiceToBlob(CustomerRec: Record Customer; var InvHdr: Record "Sales Invoice Header")
    var
        UseId: Integer;
        RecVar: Variant;
    begin
        // Choose the xmlport id based on customer (CUL vs standard)
        if (CustomerRec."No." = 'CUL') and (SalesInvXmlPortIdCUL <> 0) then
            UseId := SalesInvXmlPortIdCUL
        else
            UseId := SalesInvXmlPortId;

        if UseId = 0 then
            Error('XMLport ID not configured. Set SalesInvXmlPortId (and SalesInvXmlPortIdCUL if needed).');

        // Create writable stream to Temp Blob
        TmpBlob.CreateOutStream(OutS);

        // Export: correct signature is Export(XmlPortId: Integer, var OutStream: OutStream, var RecordVariant: Variant)
        RecVar := InvHdr;
        XmlPort.Export(UseId, OutS, RecVar);

        // Rewind to readable InStream for upload
        TmpBlob.CreateInStream(InS);
    end;

    local procedure BuildFileName(CustomerRec: Record Customer; var InvHdr: Record "Sales Invoice Header"): Text
    var
        Stamp: Text;
    begin
        // Pattern: <InvoiceNo>_MM_DD_YYYY_HH_MM_SS.xml
        Stamp := Format(CurrentDateTime, 0, '<Month,2>_<Day,2>_<Year4>_<Hours24>_<Minutes,2>_<Seconds,2>');
        exit(InvHdr."No." + '_' + Stamp + '.xml');
    end;
}