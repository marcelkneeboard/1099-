codeunit 50010 "Send EDI Purchase Order"
{
    var
        // SET THESE to your real XMLport IDs
        EDI850XmlPortIdStd: Integer;   // e.g., 50012
        EDI850XmlPortIdV101: Integer;  // e.g., 0 if unused

        Vend: Record Vendor;
        PurchHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        EDITransactionHeader: Record "EDI Transaction Header";

        Prog: Dialog;

        TmpBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;

        FileName: Text;
        FileName2: Text;
        Pos: Integer;
        EtaPos: Integer;
        FinalDestination: Boolean;
        EtaSpecialChar: Boolean;

        FTPMgt: Codeunit "FTP Management (SaaS)";

    trigger OnRun()
    begin
        PurchHeader.SetCurrentKey("Buy-from Vendor No.");

        Vend.SetRange("EDI Vendor", true);
        if Vend.Find('-') then begin
            if GuiAllowed then
                Prog.Open('#1################################');

            repeat
                Vend.TestField("EDI Export Doc. Path");
                Vend.TestField("Export Start Date");
                Vend.TestField("FTP Site");
                Vend.TestField("FTP User Name");
                Vend.TestField("FTP Password");
                Vend.TestField("Upload Path");

                PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
                PurchHeader.SetRange("Buy-from Vendor No.", Vend."No.");
                PurchHeader.SetRange("EDI PO Generated", false); // now valid after tableextension
                PurchHeader.SetFilter("Posting Date", '>=%1', Vend."Export Start Date");

                if PurchHeader.Find('-') then begin
                    if GuiAllowed then
                        Prog.Update(1, 'Creating EDI Purchase Order');

                    repeat
                        PurchHeader.SetRange("No.", PurchHeader."No.");
                        ExportAndSendEDI850PurchaseOrder(PurchHeader, FileName);
                        PurchHeader.SetRange("No.");
                    until PurchHeader.Next() = 0;
                end;
            until Vend.Next() = 0;

            if GuiAllowed then
                Prog.Close();
        end;
    end;

    procedure SendSingleDoc(var SinglePurchHeader: Record "Purchase Header")
    begin
        FinalDestination := false;
        EtaSpecialChar := false;

        Vend.Get(SinglePurchHeader."Buy-from Vendor No.");

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", SinglePurchHeader."No.");
        if PurchaseLine.Find('-') then
            repeat
                Pos := StrPos(PurchaseLine.Description, 'Final Destination');
                if Pos > 0 then begin
                    FinalDestination := true;
                    if StrPos(PurchaseLine.Description, 'Final Destination: ') = 0 then
                        Error('there is no Space after : in Final Destination');
                    if StrPos(PurchaseLine.Description, 'Final Destination:  ') > 0 then
                        Error('there is double Space after : in Final Destination');
                end;

                EtaPos := StrPos(PurchaseLine.Description, 'ETA');
                if EtaPos > 0 then begin
                    if StrPos(PurchaseLine.Description, ',') > 0 then EtaSpecialChar := true;
                    if StrPos(PurchaseLine.Description, '*') > 0 then EtaSpecialChar := true;
                    if StrPos(PurchaseLine.Description, '/') > 0 then EtaSpecialChar := true;
                    if StrPos(PurchaseLine.Description, '\') > 0 then EtaSpecialChar := true;
                    if StrPos(PurchaseLine.Description, '"') > 0 then EtaSpecialChar := true;
                    if StrPos(PurchaseLine.Description, '.') > 0 then EtaSpecialChar := true;
                end;
            until PurchaseLine.Next() = 0;

        if EtaSpecialChar then
            Error('ETA Line contain Special Characters \Please Remove!');

        if StrLen(SinglePurchHeader."Ship-to County") > 2 then
            Error('Ship to State/Zip Code: (%1) \ value should not be greater than 2 characters',
                  SinglePurchHeader."Ship-to County", StrLen(SinglePurchHeader."Ship-to County"));

        if not Vend."EDI Vendor" then
            Error('Vendor %1 is not an EDI Vendor.', SinglePurchHeader."Buy-from Vendor No.");

        if SinglePurchHeader."EDI PO Generated" then
            if not Confirm(
                'EDI Purchase Order has been Generated for %1 on %2. Do you want to recreate it.',
                false, SinglePurchHeader."No.", SinglePurchHeader."EDI PO Gen. Date")
            then
                exit;

        ExportAndSendEDI850PurchaseOrder(SinglePurchHeader, FileName);

        Message('EDI 860 transaction set represents the electronic Purchase Order Change Request');
        Message('EDI Purchase Order exported');
    end;

    local procedure ExportAndSendEDI850PurchaseOrder(var PH: Record "Purchase Header"; var OutFileName: Text)
    var
        UseXmlPortId: Integer;
        RecVar: Variant;
        TargetOut: OutStream;
    begin
        Vend.Get(PH."Buy-from Vendor No.");

        FileName2 := PH."No." + '_' +
                     Format(CurrentDateTime, 0, '<Month,2>_<Day,2>_<Year4>_<Hours24>_<Minutes,2>_<Seconds,2>') +
                     '.xml';
        OutFileName := FileName2;

        case Vend."EDI Version" of
            0, 1:
                UseXmlPortId := EDI850XmlPortIdStd;
            2:
                UseXmlPortId := EDI850XmlPortIdV101;
            else
                UseXmlPortId := EDI850XmlPortIdStd;
        end;

        if UseXmlPortId = 0 then
            Error('XMLport ID for EDI 850 is not configured.');

        // Prepare EDI Transaction Header
        EDITransactionHeader.Init();
        EDITransactionHeader.Direction := EDITransactionHeader.Direction::Out;
        EDITransactionHeader.Code := '850';
        case EDITransactionHeader.Code of
            '856':
                EDITransactionHeader.Name := 'EDI 856 Ship Notice/Manifest';
            '855':
                EDITransactionHeader.Name := 'EDI 855 Acknowledgement';
            '850':
                EDITransactionHeader.Name := 'EDI 850 Purchase Order';
        end;
        EDITransactionHeader."Created Date" := Today;
        EDITransactionHeader."Created Time" := Time;
        EDITransactionHeader.Status := EDITransactionHeader.Status::Processed;
        EDITransactionHeader."Status Detail Message" := '';
        EDITransactionHeader."Status Date" := Today;
        EDITransactionHeader."Status Time" := Time;
        EDITransactionHeader.Description := PH."Buy-from Vendor Name";
        EDITransactionHeader."Source Document Type" := EDITransactionHeader."Source Document Type"::"Purchase Order";
        EDITransactionHeader."Source Document No." := PH."No.";
        EDITransactionHeader."Source Type" := EDITransactionHeader."Source Type"::Vendor;
        EDITransactionHeader."Source No." := PH."Buy-from Vendor No.";
        EDITransactionHeader."File Name" := FileName2;

        // Export XML → TempBlob
        TmpBlob.CreateOutStream(OutStr);
        RecVar := PH;
        XmlPort.Export(UseXmlPortId, OutStr, RecVar);

        // Copy TempBlob into the EDITransactionHeader.File BLOB
        TmpBlob.CreateInStream(InStr);
        EDITransactionHeader."File".CreateOutStream(TargetOut);
        CopyStream(TargetOut, InStr);

        EDITransactionHeader.Insert();

        // Upload via FTP
        TmpBlob.CreateInStream(InStr);
        FTPMgt.FtpUploadStream(
            Vend."FTP Site",
            Vend."FTP User Name",
            Vend."FTP Password",
            Vend."Upload Path",
            FileName2,
            InStr);

        // Optionally mark as generated
        PH.Validate("EDI PO Generated", true);
        PH.Validate("EDI PO Gen. Date", Today);
        PH.Modify(true);
    end;
}