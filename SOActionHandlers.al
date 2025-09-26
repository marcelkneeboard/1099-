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
    procedure RunAMSCertificate(var SalesHeader: Record "Sales Header")
    var
        Sh: Record "Sales Header";
    begin
        Sh.SetRange("Document Type", SalesHeader."Document Type");
        Sh.SetRange("No.", SalesHeader."No.");
        Report.Run(50045, true, true, Sh);
    end;

    // === <Meat Certificate> (Report 50016) ===
    procedure RunMeatCertificate(var SalesHeader: Record "Sales Header")
    var
        Sh: Record "Sales Header";
    begin
        Sh.SetRange("Document Type", SalesHeader."Document Type");
        Sh.SetRange("No.", SalesHeader."No.");
        Report.Run(50016, true, true, Sh);
    end;

    // === <Cover Sheets> (Report 50035) ===
    procedure RunCoverSheets(var SalesHeader: Record "Sales Header")
    var
        Sh: Record "Sales Header";
    begin
        Sh.SetRange("Document Type", SalesHeader."Document Type");
        Sh.SetRange("No.", SalesHeader."No.");
        Report.Run(50035, true, true, Sh);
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

    local procedure ProbePriceList(SourceType: Enum "Price Source Type"; SourceNo: Code[20]; SalesHeader: Record "Sales Header"; ItemNo: Code[20]; UOM: Code[10]; TotalQty: Decimal; var BestUnitPrice: Decimal; var BestMinQty: Decimal)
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