codeunit 50420 "SO Action Handlers"
{
    // === Off-Invoice Allowances (Page 37002052) ===
    procedure RunOffInvoiceAllowances(var SalesHeader: Record "Sales Header")
    var
        OffInvPage: Page "Order Off-Invoice Allowances";
    begin
        OffInvPage.SetSalesHeader(SalesHeader);
        OffInvPage.RunModal();
    end;

    // === Certificate Of Origin (Report 50011) ===
    procedure RunCertificateOfOrigin(var SalesHeader: Record "Sales Header")
    var
        Sh: Record "Sales Header";
    begin
        Sh.SetRange("Document Type", SalesHeader."Document Type");
        Sh.SetRange("No.", SalesHeader."No.");
        Report.Run(50011, true, true, Sh);
    end;

    // === <AMS Certificate> (Report 50045) ===
    // Codeunit: SO Action Handlers (or wherever you run the button from)
    procedure RunAMSWordCert(SalesHeaderRec: Record "Sales Header")
    var
        SalesHeader: Record "Sales Header";
        RecRef: RecordRef;
        TempBlob: Codeunit "Temp Blob";
        OutS: OutStream;
        InS: InStream;
        Params: Text;
        FileName: Text;
        ToFile: Text;
    begin
        SalesHeader.Get(SalesHeaderRec."Document Type", SalesHeaderRec."No.");
        RecRef.GetTable(SalesHeader);

        // (Optional) request page
        Params := Report.RunRequestPage(Report::"AMS Certificate (Word)");

        // Render to Word, then download (no HYPERLINK!)
        TempBlob.CreateOutStream(OutS);
        Report.SaveAs(Report::"AMS Certificate (Word)", Params, ReportFormat::Word, OutS, RecRef);

        TempBlob.CreateInStream(InS);
        FileName := StrSubstNo('AMS Certificate %1.docx', SalesHeader."No.");
        File.DownloadFromStream(InS, 'Save AMS Certificate', '', FileName, ToFile);
    end;


    local procedure SaveWordFor(var SalesHeader: Record "Sales Header"; p1: Code[20]; p2: Code[20]; p3: Code[20]): Boolean
    var
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;
        RecRef: RecordRef;
        FileName: Text;
        ToFile: Text;
    begin
        TempBlob.CreateOutStream(OutStr);
        RecRef.GetTable(SalesHeader);

        if not TrySaveAsWord(OutStr, RecRef) then begin
            Message('Report "AMS Certificate (Word)" cannot be rendered. Assign a Word layout in Report Layout Selection and try again.');
            exit(false);
        end;

        TempBlob.CreateInStream(InStr);
        FileName := StrSubstNo('AMS_%1_%2_%3_%4.docx', SalesHeader."No.", p1, p2, p3);
        File.DownloadFromStream(InStr, 'Save AMS Certificate', '', FileName, ToFile);
        exit(true);
    end;

    [TryFunction]
    local procedure TrySaveAsWord(var OutStr: OutStream; var RecRef: RecordRef)
    begin
        Report.SaveAs(Report::"AMS Certificate (Word)", '', ReportFormat::Word, OutStr, RecRef);
    end;

    // === <Meat Certificate> (Report 50016) ===
    procedure RunMeatCertificate(SalesHeaderRec: Record "Sales Header")
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ExcelBuf: Record "Excel Buffer" temporary;
        SheetNameLbl: Label 'Meat Certificate';
    begin
        // Match NAV behavior: filter to the current Sales Header
        SalesHeader.SetRange("Document Type", SalesHeaderRec."Document Type");
        SalesHeader.SetRange("No.", SalesHeaderRec."No.");
        if not SalesHeader.FindFirst() then
            Error('Sales order not found.');

        // Build the sheet contents
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();

        // ===== Header rows =====
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Meat Certificate', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Order No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(SalesHeader."No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Sell-to Customer No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(SalesHeader."Sell-to Customer No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Sell-to Name', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(SalesHeader."Sell-to Customer Name", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();

        // ===== Lines header =====
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Line No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Description', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Quantity', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('UOM', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();

        // ===== Lines =====
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                ExcelBuf.AddColumn(SalesLine."Line No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(SalesLine."No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(SalesLine.Description, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(SalesLine.Quantity, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(SalesLine."Unit of Measure Code", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.NewRow();
            until SalesLine.Next() = 0;

        // ===== Emit workbook (SaaS-safe; produces a real .xlsx download) =====
        ExcelBuf.CreateNewBook(SheetNameLbl);
        ExcelBuf.WriteSheet(SheetNameLbl, CompanyName(), UserId());
        ExcelBuf.CloseBook();
        ExcelBuf.OpenExcel(); // prompts the browser to download the .xlsx
    end;
    // === <Cover Sheets> (Report 50035) ===
    /*  procedure RunCoverSheets_Report(SalesHeaderRec: Record "Sales Header")
      var
          SalesHeader: Record "Sales Header";
          RecRef: RecordRef;
          Params: Text;
          TempBlob: Codeunit "Temp Blob";
          OutStr: OutStream;
          InStr: InStream;
          FileName: Text;
          ToFile: Text; // required by DownloadFromStream overload
      begin
          // Match your NAV filters
          SalesHeader.SetRange("Document Type", SalesHeaderRec."Document Type");
          SalesHeader.SetRange("No.", SalesHeaderRec."No.");
          if not SalesHeader.FindFirst() then
              Error('Sales order not found.');

          // (Optional) let user set request-page options; set Params := '' to skip
          Params := Report.RunRequestPage(Report::"Cover Sheets");

          // Render the report to Excel and download
          TempBlob.CreateOutStream(OutStr);
          RecRef.GetTable(SalesHeader);
          Report.SaveAs(Report::"Cover Sheets", Params, ReportFormat::Excel, OutStr, RecRef);

          TempBlob.CreateInStream(InStr);
          FileName := StrSubstNo('CoverSheets_%1.xlsx', SalesHeaderRec."No.");
          File.DownloadFromStream(InStr, 'Save Cover Sheets', '', FileName, ToFile);
      end; */

    // ------------------------------
    // OPTION B: Excel Buffer (no report/layout needed)
    // ------------------------------
    procedure RunCoverSheets_Tabs(SalesHeaderRec: Record "Sales Header")
    var
        // Core records
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Customer: Record Customer;
        ShipToAddress: Record "Ship-to Address";

        // Excel
        ExcelBuf: Record "Excel Buffer" temporary;
        BookNameLbl: Label 'Cover Sheets';

        // Working vars
        gBillingRef: Text;
        gBillingRef1: Text;

        TotalCases: Decimal;
        TotalWeight: Decimal;

        // Optional flags you use in NAV
        VGM: Boolean;
        IMO: Boolean;
        Insurance: Boolean;

        // Pallet math
        PalletLength: Integer;
        PalletWidth: Integer;
        PalletBaseArea: Integer;
        TotalCft: Decimal;
        NumPallets: Integer;
        CFTperpallet: Decimal;
        AvgPalletHeightInches: Decimal;

        // Pickup/PO arrays (up to 4)
        PurchHeader: Record "Purchase Header";
        PurchHeaderTemp: Record "Purchase Header" temporary;
        PoNo: array[4] of Code[20];
        PickUpDate: array[4] of Date;
        PickUpLocation: array[4] of Text[250];

        // Misc
        ShippingContactPhoneNumber2: Text;
        CountryCodeTxt: Code[10];
        x: Integer;
    begin
        // --- Match Sales Order passed from page ---
        gBillingRef := SalesHeaderRec."No.";
        gBillingRef1 := gBillingRef;

        SalesHeader.SetRange("Document Type", SalesHeaderRec."Document Type");
        SalesHeader.SetRange("No.", SalesHeaderRec."No.");
        if not SalesHeader.FindFirst() then
            Error('Sales order not found.');

        Customer.Get(SalesHeader."Sell-to Customer No.");

        // Ship-to / phone
        ShipToAddress.SetRange("Customer No.", SalesHeader."Sell-to Customer No.");
        ShipToAddress.SetRange(Code, SalesHeader."Ship-to Code");
        if ShipToAddress.FindFirst() then
            ShippingContactPhoneNumber2 := ShipToAddress."Phone No."
        else
            ShippingContactPhoneNumber2 := Customer."Phone No.";

        CountryCodeTxt := SalesHeader."Sell-to Country/Region Code";
        if ShipToAddress.FindFirst() and (ShipToAddress."Country/Region Code" <> '') then
            CountryCodeTxt := ShipToAddress."Country/Region Code";

        // --- Totals (cases & weight) ---
        TotalCases := 0;
        TotalWeight := 0;
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", gBillingRef1);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet() then
            repeat
                if (SalesLine."Unit of Measure Code" = 'CASE') or (SalesLine."Unit of Measure Code" = 'CASE2') then
                    TotalCases := TotalCases + SalesLine.Quantity;

                // assumes custom "Case Net Weight" on Sales Line
                TotalWeight := Round(TotalWeight + (SalesLine.Quantity * SalesLine."Case Net Weight"), 0.01);
            until SalesLine.Next() = 0;

        // --- Build list of related POs (up to 4) ---
        Clear(PurchHeaderTemp);
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet() then
            repeat
                if (SalesLine."Special Order Purchase No." <> '') and
                   not PurchHeaderTemp.Get(PurchHeaderTemp."Document Type"::Order, SalesLine."Special Order Purchase No.") then
                    if PurchHeader.Get(PurchHeader."Document Type"::Order, SalesLine."Special Order Purchase No.") then begin
                        PurchHeaderTemp := PurchHeader;
                        PurchHeaderTemp.Insert();
                    end;
            until SalesLine.Next() = 0;

        if PurchHeaderTemp.FindFirst() then begin
            for x := 1 to 4 do begin
                PoNo[x] := PurchHeaderTemp."No.";
                // replace with your real pickup date field if you have one
                PickUpDate[x] := PurchHeaderTemp."Expected Receipt Date";
                PickUpLocation[x] := StrSubstNo('%1, %2', PurchHeaderTemp."Buy-from Vendor Name", PurchHeaderTemp."Buy-from City");
                if PurchHeaderTemp.Next() = 0 then
                    x := 4;
            end;
        end;

        // --- Pallet height math ---
        if (SalesHeader."Container Size" = SalesHeader."Container Size"::"20") or
           (SalesHeader."Container Size" = SalesHeader."Container Size"::"40") then begin
            PalletLength := 48; // inches
            PalletWidth := 40;  // inches
            PalletBaseArea := PalletLength * PalletWidth;

            TotalCft := 0;
            SalesLine.Reset();
            SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            if SalesLine.FindSet() then
                repeat
                    SalesLine.CalcFields("Cubic Total");
                    if SalesLine."Cubic Total" > 0 then
                        TotalCft := TotalCft + Round(SalesLine."Cubic Total", 1, '>');
                until SalesLine.Next() = 0;

            if PalletBaseArea = 0 then
                Error('Pallet base area cannot be zero.');

            if SalesHeader."Container Size" = SalesHeader."Container Size"::"20" then
                NumPallets := 9
            else
                NumPallets := 20;

            if NumPallets = 0 then
                Error('Number of pallets is zero or not set.');

            CFTperpallet := TotalCft / NumPallets;
            AvgPalletHeightInches := (CFTperpallet * 1728) / PalletBaseArea; // 12^3
        end;

        // --- Create workbook ---
        ExcelBuf.CreateNewBook(BookNameLbl);

        // =====================================================================
        //  Booking Request
        // =====================================================================
        ExcelBuf.DeleteAll();

        EnterCell(1, 1, 'BOOKING INFORMATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(2, 1, 'DATE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(3, 1, 'CONSIGNEE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(4, 1, 'SALES ORDER(S) NO.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(5, 1, 'FREIGHT TERMS', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 1, 'TRANSPORT METHOD', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'CONTAINER SIZE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 1, 'TEMPERATURE CONTROL', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 1, 'VENT', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 1, 'COUNTRY OF DESTINATION', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 1, 'VGM', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 1, 'IMO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 1, 'INSURANCE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(14, 1, 'DATES:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 1, 'SPOTTING DATE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(2, 2, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(3, 2, Customer.Name, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(4, 2, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(5, 2, SalesHeader.Incoterms, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 2, SalesHeader."Transport Method", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 2, Format(SalesHeader."Container Size"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 2, Format(SalesHeader."Temperature Control"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 2, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 2, CountryCodeTxt, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 2, YesNo(VGM), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 2, YesNo(IMO), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 2, YesNo(Insurance), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 2, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('Booking Request', ExcelBuf);

        // =====================================================================
        //  LTL REQUEST FORM
        // =====================================================================
        ExcelBuf.DeleteAll();

        EnterCell(1, 1, 'LTL REQUEST FORM', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(3, 1, 'TODAYS DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(4, 1, 'INTERNATIONAL CUSTOMER SERVICE REP.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 1, 'CUSTOMERS NAME:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'SO Numbers:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(3, 2, Format(Today), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(4, 2, SalesHeader."Responsibility Center", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 2, SalesHeader."Sell-to Customer Name", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 2, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // PO block #1
        EnterCell(9, 1, 'PICK UP DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 1, 'PICK UP LOCATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 1, 'PO #''S', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 2, Format(PickUpDate[1]), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 2, PickUpLocation[1], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 2, PoNo[1], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // PO block #2
        EnterCell(13, 1, 'PICK UP DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 1, 'PICK UP LOCATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 1, 'PO #''S', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 2, Format(PickUpDate[2]), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 2, PickUpLocation[2], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 2, PoNo[2], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // PO block #3
        EnterCell(17, 1, 'PICK UP DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(18, 1, 'PICK UP LOCATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 1, 'PO #''S', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(17, 2, Format(PickUpDate[3]), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(18, 2, PickUpLocation[3], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 2, PoNo[3], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // PO block #4
        EnterCell(21, 1, 'PICK UP DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 1, 'PICK UP LOCATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 1, 'PO #''S', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 2, Format(PickUpDate[4]), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 2, PickUpLocation[4], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 2, PoNo[4], false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(25, 1, 'DELIVERY DATE:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(25, 2, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 1, 'DELIVERY LOCATION:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 2, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('LTL REQUEST FORM', ExcelBuf);

        // =====================================================================
        //  PickUp Instructions
        // =====================================================================
        ExcelBuf.DeleteAll();

        // Title (left header)
        EnterCell(6, 1, 'General Shipping Instructions & Shipping Checklist', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'For Office Use', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left side (customer / order)
        EnterCell(8, 1, 'Customer', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 1, 'Country', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 1, 'SO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(8, 2, SalesHeader."Sell-to Customer Name", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 2, SalesHeader."Sell-to Country/Region Code", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 2, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Pallet height note
        EnterCell(12, 2, StrSubstNo('Pallet Height = %1', Format(AvgPalletHeightInches)), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Right header block (Pick Up info)
        EnterCell(8, 8, 'Pick Up', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 9, 'Tropical Foods LLC', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(9, 8, 'Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 9, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(10, 8, 'Appt Number/Time', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 9, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(11, 8, 'Address', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 9, '1665 NW 102 Ave, Suite 103', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 9, 'Miami, FL 33172', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(13, 8, 'Contact', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 9, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(14, 8, 'Phone', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 9, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(15, 8, 'Other Docs Required', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 9, 'Please list Docs', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Divider
        EnterCell(17, 1, 'For Warehouse Use', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left – Carrier Information block
        EnterCell(18, 1, 'Carrier Information', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 6, 'Name', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(20, 6, 'Contact', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(20, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 6, 'Phone', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 6, 'Docs', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 7, 'Y/N', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 6, '# of Plts/Cases', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 6, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Right – Warehouse metrics column
        EnterCell(19, 9, '# of Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 10, Format(SalesHeader."Pallet Override"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(20, 9, '# of Cases', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(20, 10, Format(TotalCases), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(21, 9, 'Trailer/Container #', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 10, SalesHeader."Container No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(22, 9, 'Seal #', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 10, SalesHeader."Seal No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(23, 9, 'Weight (Lbs)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 10, Format(TotalWeight), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(24, 9, 'Shorts', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 10, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Headers for a detail table area (right)
        EnterCell(26, 12, 'UPC', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 14, 'CASES', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Temperature at bottom-right
        EnterCell(30, 9, 'Temperature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(30, 10, Format(SalesHeader."Temperature Control"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('PickUp Instructions', ExcelBuf);

        // =====================================================================
        //  Delivery Instructions
        // =====================================================================
        ExcelBuf.DeleteAll();

        // Title (left header)
        EnterCell(6, 1, 'General Shipping Instructions & Shipping Checklist', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'For Office Use', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left side (customer / order)
        EnterCell(8, 1, 'Customer', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 1, 'Country', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 1, 'SO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(8, 2, SalesHeader."Sell-to Customer Name", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 2, SalesHeader."Sell-to Country/Region Code", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 2, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Special Instructions (left half)
        EnterCell(12, 1, 'Special Instructions (check if applies)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Yes/No column (matches left “Yes/No” stack in screenshot)
        EnterCell(13, 1, YesNo(false), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf); // Fumigated Pallets (fill if you track this)
        EnterCell(14, 1, YesNo(SalesHeader."Meat Inspection"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 1, YesNo(SalesHeader."Sed Required"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(16, 1, YesNo(IMO), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Labels aligned toward the middle (left half)
        EnterCell(13, 8, 'Fumigated Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 8, 'Meat Inspection/ Egg Certificate', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 8, 'SED', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(16, 8, 'IMO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(17, 8, 'Other:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Right header block (Delivery info)
        EnterCell(8, 12, 'Delivery', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 13, SalesHeader."Ship-to Name", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(9, 12, 'Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 13, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(10, 12, 'Appt Number/Time', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(11, 12, 'Address', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(11, 13, SalesHeader."Ship-to Address", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 13, SalesHeader."Ship-to City", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 13, SalesHeader."Ship-to County", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 13, SalesHeader."Ship-to Post Code", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(15, 12, 'Contact', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 13, SalesHeader."Ship-to Contact", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(16, 12, 'Phone', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(16, 13, ShippingContactPhoneNumber2, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(17, 12, 'Booking', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(17, 13, SalesHeader."Booking No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(18, 12, 'Other Docs Required', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(18, 13, 'Please list Docs', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Divider
        EnterCell(20, 1, 'For Warehouse Use', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left – Carrier Information block
        EnterCell(21, 1, 'Carrier Information', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 6, 'Name', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 6, 'Contact', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 6, 'Phone', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(25, 6, 'Docs', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(25, 7, 'Y/N', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 6, '# of Plts/Cases', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 6, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Right – Warehouse metrics column
        EnterCell(22, 12, '# of Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 13, Format(SalesHeader."Pallet Override"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(23, 12, '# of Cases', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 13, Format(TotalCases), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(24, 12, 'Trailer/Container #', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 13, SalesHeader."Container No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(25, 12, 'Seal #', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(25, 13, SalesHeader."Seal No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(26, 12, 'Weight (Lbs)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 13, Format(TotalWeight), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(27, 12, 'Shorts', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Headers for the detail area at bottom right
        EnterCell(29, 14, 'UPC', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(29, 16, 'CASES', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Temperature at bottom-right
        EnterCell(31, 12, 'Temperature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(31, 13, Format(SalesHeader."Temperature Control"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Customer Warehouse Receiving Information (left bottom)
        EnterCell(29, 1, 'Customer Warehouse Receiving Information', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(30, 6, 'Printed Name', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(30, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(31, 6, '# of Cases', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(31, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(32, 6, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(32, 7, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Small disclaimer text (single line)
        EnterCell(34, 1, 'The above described property is received and accepted in apparent good order, count and condition verified, except as otherwise noted on this document at the time of receipt by Consignee', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('Delivery Instructions', ExcelBuf);

        // =====================================================================
        //  Container Loading Instructions
        // =====================================================================
        ExcelBuf.DeleteAll();

        // Title
        EnterCell(3, 1, 'CONTAINER LOADING INSTRUCTIONS', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left header: ORDER INFORMATION (OFFICE)
        EnterCell(5, 1, 'ORDER INFORMATION (OFFICE )', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 1, 'Customer', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'Country', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 1, 'SO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 1, 'Ship Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 1, 'Equipment (Cntr Size)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(6, 2, Customer.Name, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 2, SalesHeader."Sell-to Country/Region Code", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 2, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 2, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(10, 2, Format(SalesHeader."Container Size"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Middle header: SPECIAL INSTRUCTIONS (Office)
        EnterCell(5, 9, 'SPECIAL INSTRUCTIONS (Office)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 9, '34F Continuous', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 9, 'Fumigated Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 9, 'Frozen', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 9, 'IMO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Right: Special Instructions text (pallet height)
        EnterCell(5, 15, 'Special Instructions:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(5, 16, StrSubstNo('Pallet Height = %1', Format(AvgPalletHeightInches)), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Divider
        EnterCell(12, 1, 'Cross Docking Info.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Section headers (green bars in your template)
        EnterCell(13, 8, 'Weight Per Pallet', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 12, 'WAREHOUSE INFORMATION', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(14, 12, 'CONTAINER DETAILS', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Left table: PLT #1 … PLT #23
        for x := 1 to 23 do begin
            // Labels in column 9, starting at row 15
            EnterCell(14 + x, 9, StrSubstNo('PLT # %1', x), true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
            // (Optional) place holder cell next to each PLT row for entering weights (column 10)
            EnterCell(14 + x, 10, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        end;

        // Right table: container details (values filled where available)
        EnterCell(15, 12, 'Load Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 13, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(16, 12, 'Booking No.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(16, 13, SalesHeader."Booking No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(17, 12, 'Shipping Line', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(17, 13, SalesHeader."Shipping Line", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(18, 12, 'Container No.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(18, 13, SalesHeader."Container No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(19, 12, 'Seal No.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 13, SalesHeader."Seal No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(20, 12, 'Temp Recorder No.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(20, 13, SalesHeader."Temp Recorder No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(21, 12, 'Total Physical Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 13, Format(SalesHeader."Pallet Override"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(22, 12, 'Total Pallet Spaces', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 13, Format(NumPallets), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(23, 12, 'Verified By (Print Name)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(24, 12, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(24, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Driver info section
        EnterCell(26, 12, 'DRIVER INFORMATION', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 12, 'Carrier', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(28, 12, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(28, 13, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // Photocopy note
        EnterCell(30, 12, 'PHOTOCOPY OF DRIVER LICENSE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('Container Loading Instructions', ExcelBuf);

        // =====================================================================
        //  Air Loading Instructions
        // =====================================================================
        ExcelBuf.DeleteAll();

        // Title
        EnterCell(3, 1, 'AIR LOADING INSTRUCTIONS', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // LEFT: ORDER INFORMATION (OFFICE)
        EnterCell(5, 1, 'ORDER INFORMATION (OFFICE )', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 1, 'Customer', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 1, 'Country', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 1, 'SO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 1, 'Ship Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(6, 3, SalesHeader."Sell-to Customer Name", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 3, SalesHeader."Sell-to Country/Region Code", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 3, gBillingRef, false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(9, 3, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // MIDDLE: SPECIAL INSTRUCTIONS (Office)
        EnterCell(5, 9, 'SPECIAL INSTRUCTIONS (Office)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 9, '34F Continuous', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 9, 'Fumigated Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 9, 'Pallet height cannot exceed 58 inches', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // RIGHT: IMO / Docs / Other
        EnterCell(6, 14, 'IMO', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(6, 15, YesNo(IMO), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 14, 'Docs required', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(7, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 14, 'Other:', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(8, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // ROW OF SECTION HEADERS
        EnterCell(12, 1, 'Notes', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 9, 'Weight Per Pallet', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(12, 13, 'WAREHOUSE INFORMATION', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(13, 13, 'SHIPMENT DETAILS', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // CENTER: PLT #1 … PLT #26
        for x := 1 to 26 do begin
            EnterCell(13 + x, 11, StrSubstNo('PLT # %1', x), true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
            EnterCell(13 + x, 12, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        end;

        // RIGHT: Shipment Details
        EnterCell(15, 13, 'Load Date', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(15, 15, Format(SalesHeader."Shipment Date"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(16, 13, 'AWB Number', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(16, 15, SalesHeader."Booking No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(17, 13, 'Airline/Forwarder', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(17, 15, SalesHeader."Shipping Line", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(18, 13, 'Flight', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(18, 15, SalesHeader."Flight No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(19, 13, 'Temp Recorder No.', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(19, 15, SalesHeader."Temp Recorder No.", false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(20, 13, 'Total Physical Pallets', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(20, 15, Format(SalesHeader."Pallet Override"), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(21, 13, 'Total Pallet Spaces', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(21, 15, Format(NumPallets), false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(22, 13, 'Verified By (Print Name)', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(22, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        EnterCell(23, 13, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(23, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // DRIVER INFORMATION
        EnterCell(25, 13, 'DRIVER INFORMATION', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 13, 'Carrier', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(26, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 13, 'Signature', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);
        EnterCell(27, 15, '', false, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        // PHOTOCOPY NOTE
        EnterCell(29, 13, 'PHOTOCOPY OF DRIVER LICENSE', true, false, false, '', ExcelBuf."Cell Type"::Text, ExcelBuf);

        FlushSheet('Air Loading Instructions', ExcelBuf);

        // Finish
        ExcelBuf.CloseBook();
        ExcelBuf.OpenExcel();
    end;

    // ============ helpers ============

    local procedure EnterCell(RowNo: Integer; ColumnNo: Integer; CellValue: Text; Bold: Boolean; Italic: Boolean; UnderLine: Boolean; NumberFormat: Text; CellType: Option Number,Text,Date,Time,DateTime; var ExcelBuf: Record "Excel Buffer" temporary)
    begin
        ExcelBuf.Init();
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := CellValue;
        ExcelBuf.Formula := '';
        ExcelBuf.Bold := Bold;
        ExcelBuf.Italic := Italic;
        ExcelBuf.Underline := UnderLine;
        // NumberFormat ignored (not exposed on base Excel Buffer)
        ExcelBuf."Cell Type" := CellType;
        ExcelBuf.Insert();
    end;

    local procedure FlushSheet(SheetName: Text; var ExcelBuf: Record "Excel Buffer" temporary)
    begin
        // IMPORTANT: select or add the worksheet before writing
        ExcelBuf.SelectOrAddSheet(SheetName);
        ExcelBuf.WriteSheet(SheetName, CompanyName(), UserId());
    end;

    local procedure YesNo(B: Boolean): Text
    begin
        if B then
            exit('Yes')
        else
            exit('No');
    end;


    // === <Auto Assign Lot No.> ===
    procedure AutoAssignLot(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        ConfirmTxt: Label 'Auto-assign lots to all item lines on this order?';
    begin
        if SalesHeader."Auto Lot Used" then
            Error('You can only run Auto Lot once.');

        if SalesHeader.Status = SalesHeader.Status::Released then
            Error('Sales Order must be Open');

        if not Confirm(ConfirmTxt) then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("Special Order Purchase No.", '');
        SalesLine.SetFilter(Quantity, '>%1', 0);

        if SalesLine.FindSet() then
            repeat
                // Provided by your Sales Line tableextension 70422; stub or real logic.
                SalesLine.AutoAssignLot();
            until SalesLine.Next() = 0;

        SalesHeader."Auto Lot Used" := true;
        SalesHeader.Modify(true);

        Commit();
        Message('Auto Lot Finished');
    end;

    // === <Verify Original Qty. Price> — IMPLEMENTED (Price List Line) ===
    procedure VerifyOriginalQtyPrice(var SalesHeader: Record "Sales Header")
    var
        SL: Record "Sales Line";
        UpdatedItemCount: Integer;
        LastItemNo: Code[20];
        TotalQty: Decimal;
        BestUnitPrice: Decimal;
        UOM: Code[10];
    begin
        UpdatedItemCount := 0;
        LastItemNo := '';

        // Iterate distinct items on the order
        SL.Reset();
        SL.SetRange("Document Type", SalesHeader."Document Type");
        SL.SetRange("Document No.", SalesHeader."No.");
        SL.SetRange(Type, SL.Type::Item);

        if SL.FindSet() then
            repeat
                if (SL."No." <> '') and (SL."No." <> LastItemNo) then begin
                    LastItemNo := SL."No.";
                    UOM := SL."Unit of Measure Code";

                    // 1) total quantity across all lines for this item on the order
                    TotalQty := GetTotalQtyForItemOnOrder(SalesHeader, LastItemNo);

                    // 2) find best unit price from Price List Lines (Customer -> Cust. Price Group -> All Customers)
                    BestUnitPrice := FindBestUnitPriceFromPriceLists(SalesHeader, LastItemNo, UOM, TotalQty);

                    // 3) apply to all lines for this item if it differs (> 0 and change)
                    if BestUnitPrice > 0 then
                        if UpdateUnitPriceForItemOnOrder(SalesHeader, LastItemNo, BestUnitPrice) > 0 then
                            UpdatedItemCount += 1;
                end;
            until SL.Next() = 0;

        if UpdatedItemCount > 0 then
            Message('%1 item(s) updated based on total quantity price breaks.', UpdatedItemCount)
        else
            Message('No price changes were required.');
    end;

    // Sum the total Quantity on the order for a given Item No.
    local procedure GetTotalQtyForItemOnOrder(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]): Decimal
    var
        SL: Record "Sales Line";
        Total: Decimal;
    begin
        Total := 0;
        SL.Reset();
        SL.SetRange("Document Type", SalesHeader."Document Type");
        SL.SetRange("Document No.", SalesHeader."No.");
        SL.SetRange(Type, SL.Type::Item);
        SL.SetRange("No.", ItemNo);
        if SL.FindSet() then
            repeat
                // If you have an "Original Quantity" field, replace SL.Quantity with that here.
                Total += SL.Quantity;
            until SL.Next() = 0;
        exit(Total);
    end;

    // Choose best Unit Price from Price List Line (new pricing)
    local procedure FindBestUnitPriceFromPriceLists(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]; UOM: Code[10]; TotalQty: Decimal): Decimal
    var
        PLLForEnum: Record "Price List Line"; // used only to access enum values
        BestUnitPrice: Decimal;
        BestMinQty: Decimal;
    begin
        BestUnitPrice := 0;
        BestMinQty := -1;

        // 1) Customer
        ProbePriceList(
            PLLForEnum."Source Type"::Customer,
            SalesHeader."Sell-to Customer No.",
            SalesHeader, ItemNo, UOM, TotalQty,
            BestUnitPrice, BestMinQty);

        if BestUnitPrice > 0 then
            exit(BestUnitPrice);

        // 2) Customer Price Group
        if SalesHeader."Customer Price Group" <> '' then begin
            ProbePriceList(
                PLLForEnum."Source Type"::"Customer Price Group",
                SalesHeader."Customer Price Group",
                SalesHeader, ItemNo, UOM, TotalQty,
                BestUnitPrice, BestMinQty);
            if BestUnitPrice > 0 then
                exit(BestUnitPrice);
        end;

        // 3) All Customers
        ProbePriceList(
            PLLForEnum."Source Type"::"All Customers",
            '',
            SalesHeader, ItemNo, UOM, TotalQty,
            BestUnitPrice, BestMinQty);

        exit(BestUnitPrice);
    end;

    local procedure ProbePriceList(SourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                   SalesHeader: Record "Sales Header";
                                                   ItemNo: Code[20];
                                                   UOM: Code[10];
                                                   TotalQty: Decimal; var BestUnitPrice: Decimal; var BestMinQty: Decimal)
    var
        L: Record "Price List Line";
    begin
        L.Reset();
        L.SetRange("Price Type", L."Price Type"::Sale);
        L.SetRange("Source Type", SourceType);
        if SourceType <> L."Source Type"::"All Customers" then
            L.SetRange("Source No.", SourceNo)
        else
            L.SetRange("Source No.", '');

        L.SetRange("Asset Type", L."Asset Type"::Item);
        L.SetRange("Asset No.", ItemNo);

        if UOM <> '' then
            L.SetRange("Unit of Measure Code", UOM)
        else
            L.SetRange("Unit of Measure Code", ''); // only blank-UOM prices match when line UOM is blank

        // If you use currency-specific price lists, uncomment:
        // L.SetRange("Currency Code", SalesHeader."Currency Code");

        // Date validity
        L.SetFilter("Starting Date", '..%1', SalesHeader."Order Date");
        L.SetFilter("Ending Date", '%1|%2..', 0D, SalesHeader."Order Date");

        // Qty break
        L.SetFilter("Minimum Quantity", '..%1', TotalQty);

        if L.FindSet() then
            repeat
                if (L."Unit Price" > 0) and (L."Minimum Quantity" >= BestMinQty) then begin
                    BestMinQty := L."Minimum Quantity";
                    BestUnitPrice := L."Unit Price";
                end;
            until L.Next() = 0;
    end;

    // Update all lines for that item on this order; returns the number of lines changed
    local procedure UpdateUnitPriceForItemOnOrder(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]; NewUnitPrice: Decimal): Integer
    var
        SL: Record "Sales Line";
        Changed: Integer;
    begin
        Changed := 0;
        SL.Reset();
        SL.SetRange("Document Type", SalesHeader."Document Type");
        SL.SetRange("Document No.", SalesHeader."No.");
        SL.SetRange(Type, SL.Type::Item);
        SL.SetRange("No.", ItemNo);

        if SL.FindSet(true) then
            repeat
                if SL."Unit Price" <> NewUnitPrice then begin
                    SL.Validate("Unit Price", NewUnitPrice);
                    SL.Modify(true);
                    Changed += 1;
                end;
            until SL.Next() = 0;

        exit(Changed);
    end;

    // === Apply Promo Code (simple opener; keeps your page action happy) ===
    procedure ApplyPromoCode(var SalesHeader: Record "Sales Header")
    begin
        // If your page exists, keep this. If not, replace with a Message() until the page is added.
        PAGE.Run(PAGE::"Promo Code List");
    end;
}