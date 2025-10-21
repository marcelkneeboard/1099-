xmlport 50022 "Import Sales Order File" //50022
{
    Caption = 'Import Sales Order File';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // SINGLE ROOT ELEMENT
        textelement(SOFileRoot)
        {
            // Optional payload-level value; captured but not used unless you want it
            textelement(ItemWeight) { }

            // Each <Integer> node = one logical line row (header fields are repeated in the row)
            tableelement(Int; Integer)
            {
                AutoSave = false;

                // ----- Header-ish values (repeated per row) -----
                textelement(PONumber) { }
                textelement(FunctionCode) { }
                textelement(POChangeNumber) { }
                textelement(Sender) { }
                textelement(Receiver) { }
                textelement(DocumentDate) { }
                textelement(DeliveryDate) { }
                textelement(ShipNotBeforeDate) { }
                textelement(ShipNotLaterThanDate) { }
                textelement(CancelDate) { }
                textelement(OrderCurrency) { }
                textelement(BuyerGLN) { }
                textelement(BuyerCompanyName) { }
                textelement(BuyerAddress) { }
                textelement(City) { }
                textelement(BuyerDeptEmployee) { }
                textelement(InvoiceeGLN) { }
                textelement(InvoiceeCompanyName) { }
                textelement(SupplierGLN) { }
                textelement(SupplierCompanyName) { }
                textelement(SupplierDeptEmployee) { }
                textelement(TelephoneNo) { }
                textelement(DeliveryLocation) { }
                textelement(DeliveryLocationContactName) { }
                textelement(DeliveryNameofLocation) { }
                textelement(DeliveryLocationAddress) { }
                textelement(DeliveryLocationCity) { }
                textelement(DeliveryLocationTelNo) { }
                textelement(MutuallyDefined) { }
                textelement(PurchaseInformation) { }
                textelement(ReturnsInformation) { }

                // ----- Line values -----
                textelement(LineNoTxt) { XmlName = 'LineNo'; }
                textelement(LineActionRequest) { }
                textelement(GTIN) { }
                textelement(ItemCode) { }
                textelement(DescriptionTxt) { XmlName = 'Description'; }
                textelement(NotesToSupplier) { }
                textelement(Reference) { }
                textelement(DeliveryGLN) { }
                textelement(LocationName) { }
                textelement(SplitQuantity) { }
                textelement(LineDeliveryDate) { }
                textelement(QuantityTxt) { XmlName = 'Quantity'; }
                textelement(FreeQuantity) { }
                textelement(MeasureUnit) { }
                textelement(NumberOfPackages) { }
                textelement(PackagesIdentifications) { }
                textelement(TypeOfPackages) { }
                textelement(UnitPriceNetGross) { }
                textelement(Code) { }
                textelement(Basic) { }
                textelement(DisChargeAmount) { }

                // IMPORTANT: We hook into the LAST node of the row so we know the whole row is loaded.
                textelement(NetAmount)
                {
                    trigger OnAfterAssignVariable()
                    begin
                        // Ensure we have (or create) the correct Sales Header for this row
                        EnsureHeader(PONumber);
                        // Create the line for the values in the current <Integer> block
                        CreateLineForCurrent();
                    end;
                }
            }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Defaults)
                {
                    field(DefaultCustomerNo; DefaultCustomerNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Default Customer No.';
                    }
                    field(DefaultLocation; DefaultLocation)
                    {
                        ApplicationArea = All;
                        Caption = 'Default Location Code';
                    }
                    field(AutoPost; AutoPost)
                    {
                        ApplicationArea = All;
                        Caption = 'Post after import';
                    }
                }
            }
        }
    }

    // ===== State for the order being built =====
    var
        CurrPONo: Code[35];
        HeaderInited: Boolean;
        SH: Record "Sales Header";
        SL: Record "Sales Line";

        // Reusable helpers
        ItemRef: Record "Item Reference";
        Cust: Record Customer;

        DefaultCustomerNo: Code[20];
        DefaultLocation: Code[10];
        AutoPost: Boolean;

    // ================== Header management ==================
    local procedure EnsureHeader(PONoTxt: Text)
    var
        DocDate: Date;
        ShipDate: Date;
        PromDate: Date;
    begin
        // Same PO? keep using the current header
        if HeaderInited and (CurrPONo = CopyStr(PONoTxt, 1, 35)) then
            exit;

        // Start a new header
        HeaderInited := false;

        if DefaultCustomerNo = '' then
            Error('Default Customer No. is required.');

        if not Cust.Get(DefaultCustomerNo) then
            Error('Customer %1 not found.', DefaultCustomerNo);

        // Dates (derived from row)
        DocDate := ParseDateSafe(DocumentDate);
        ShipDate := ParseDateSafe(DeliveryDate);
        PromDate := ParseDateSafe(ShipNotLaterThanDate);
        if PromDate = 0D then
            PromDate := ParseDateSafe(CancelDate);

        Clear(SH);
        SH.Init();
        SH.Validate("Document Type", SH."Document Type"::Order);
        SH.Validate("Sell-to Customer No.", Cust."No.");

        if PONoTxt = '' then
            Error('PONumber (External Document No.) is required in the file.');

        SH.Validate("External Document No.", CopyStr(PONoTxt, 1, MaxStrLen(SH."External Document No.")));

        if DocDate <> 0D then
            SH.Validate("Document Date", DocDate);
        if ShipDate <> 0D then
            SH.Validate("Shipment Date", ShipDate);
        if PromDate <> 0D then
            SH.Validate("Promised Delivery Date", PromDate);

        // Map a few names/addresses if present
        if BuyerCompanyName <> '' then
            SH."Bill-to Name" := CopyStr(BuyerCompanyName, 1, MaxStrLen(SH."Bill-to Name"));
        if DeliveryNameofLocation <> '' then
            SH."Ship-to Name" := CopyStr(DeliveryNameofLocation, 1, MaxStrLen(SH."Ship-to Name"));
        if DeliveryLocationAddress <> '' then
            SH."Ship-to Address" := CopyStr(DeliveryLocationAddress, 1, MaxStrLen(SH."Ship-to Address"));
        if DeliveryLocationCity <> '' then
            SH."Ship-to City" := CopyStr(DeliveryLocationCity, 1, MaxStrLen(SH."Ship-to City"));

        if DefaultLocation <> '' then
            SH.Validate("Location Code", DefaultLocation);

        SH.Insert(true);

        CurrPONo := SH."External Document No.";
        HeaderInited := true;
    end;

    // ================== Line creation ==================
    local procedure CreateLineForCurrent()
    var
        QtyDec: Decimal;
        PriceDec: Decimal;
        LineNoInt: Integer;
        UOMCode: Code[10];
        ItemNo: Code[20];
        ItemResolved: Boolean;
    begin
        if not HeaderInited then
            Error('Internal: Header not initialized before line creation.');

        Clear(SL);
        SL.Init();
        SL.Validate("Document Type", SH."Document Type");
        SL.Validate("Document No.", SH."No.");
        SL.Type := SL.Type::Item;

        // Resolve Item: 1) GTIN as Bar Code  2) ItemCode direct
        ItemResolved := false;

        if GTIN <> '' then begin
            ItemRef.Reset();
            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
            ItemRef.SetRange("Reference No.", GTIN);
            if ItemRef.FindFirst() then begin
                ItemNo := ItemRef."Item No.";
                ItemResolved := true;
            end;
        end;

        if (not ItemResolved) and (ItemCode <> '') then begin
            ItemNo := CopyStr(ItemCode, 1, 20);
            ItemResolved := true; // will validate below; errors if not a valid item
        end;

        if not ItemResolved then
            Error('Unable to resolve Item for PO %1 (GTIN=%2, ItemCode=%3).', CurrPONo, GTIN, ItemCode);

        SL.Validate("No.", ItemNo);

        // Description
        if DescriptionTxt <> '' then
            SL.Validate(Description, CopyStr(DescriptionTxt, 1, MaxStrLen(SL.Description)));

        // Quantity
        if not TryParseDecimal(QuantityTxt, QtyDec) then
            QtyDec := 0;
        SL.Validate(Quantity, QtyDec);

        // UOM
        if MeasureUnit <> '' then begin
            UOMCode := CopyStr(MeasureUnit, 1, 10);
            SL.Validate("Unit of Measure Code", UOMCode);
        end;

        // Unit Price
        if TryParseDecimal(UnitPriceNetGross, PriceDec) then
            SL.Validate("Unit Price", PriceDec);

        // Optional: map line no.
        if Evaluate(LineNoInt, LineNoTxt) then
            SL."Line No." := LineNoInt;

        SL.Insert(true);
    end;

    // ================== Helpers ==================
    local procedure TryParseDecimal(Txt: Text; var Value: Decimal): Boolean
    begin
        exit(Evaluate(Value, Txt));
    end;

    local procedure ParseDateSafe(DateTxt: Text): Date
    var
        D: Date;
    begin
        if DateTxt = '' then
            exit(0D);

        // YYYYMMDD
        if StrLen(DateTxt) = 8 then
            if Evaluate(D, CopyStr(DateTxt, 1, 4) + '-' + CopyStr(DateTxt, 5, 2) + '-' + CopyStr(DateTxt, 7, 2)) then
                exit(D);

        // ISO / natural
        if Evaluate(D, DateTxt) then
            exit(D);

        // MM/DD/YYYY
        if (StrLen(DateTxt) = 10) and (CopyStr(DateTxt, 3, 1) = '/') then
            if Evaluate(D, CopyStr(DateTxt, 7, 4) + '-' + CopyStr(DateTxt, 1, 2) + '-' + CopyStr(DateTxt, 4, 2)) then
                exit(D);

        exit(0D);
    end;

    // ================== Lifecycle ==================
    trigger OnPostXmlPort()
    begin
        if AutoPost and HeaderInited then
            PostOrder(SH);
    end;

    local procedure PostOrder(var H: Record "Sales Header")
    var
        PostCU: Codeunit "Sales-Post";
    begin
        H.TestField("No.");
        PostCU.Run(H);
    end;
}