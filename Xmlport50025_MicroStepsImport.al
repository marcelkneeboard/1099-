xmlport 50025 "Micro Steps Import" //50025
{
    Caption = 'Micro Steps Import';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // ✅ Exactly one root element
        textelement(Root)
        {
            // Optional file-level value; read if present
            textelement(ItemWeight) { }

            // Each XML “row” handled by an Integer tableelement so we can run row logic once per set of nodes
            tableelement(Int; Integer)
            {
                AutoSave = false;

                // ---- Row fields from your spec ----
                textelement(PONumber) { }
                textelement(DocumentDate) { }
                textelement(DeliveryDate) { }
                textelement(BuyerCompanyName) { }
                textelement(Supplier) { }
                textelement(LineNo) { }
                textelement(GTIN) { }
                textelement(ItemCode) { }
                textelement(Description) { }
                textelement(Quantity) { }
                textelement(MeasureUnit) { }
                textelement(UnitPriceNetGross) { }
                textelement(NetAmount) { }

                // Correct trigger for per-row processing
                trigger OnAfterGetRecord()
                begin
                    // Require a vendor or allow resolving by Supplier name
                    if (RP_VendorNo = '') and (not RP_AllowVendorByName) then
                        Error('Vendor No. is required on the request page (or enable "Resolve Vendor by Supplier Name").');

                    EnsurePOHeader(PONumber);
                    CreateLineFromRow();
                end;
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
                    field(RP_VendorNo; RP_VendorNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor No.';
                        ToolTip = 'If empty, the importer can try to resolve the vendor by the Supplier name if that option is enabled.';
                    }
                    field(RP_AllowVendorByName; RP_AllowVendorByName)
                    {
                        ApplicationArea = All;
                        Caption = 'Resolve Vendor by Supplier Name';
                        ToolTip = 'When checked and Vendor No. is empty, the importer will try to find a vendor with Name = Supplier.';
                    }
                    field(RP_DefaultLocation; RP_DefaultLocation)
                    {
                        ApplicationArea = All;
                        Caption = 'Default Location Code';
                    }
                    field(RP_AutoPost; RP_AutoPost)
                    {
                        ApplicationArea = All;
                        Caption = 'Post after import (Receive + Invoice)';
                        ToolTip = 'Posts the created purchase orders after import.';
                    }
                }
            }
        }
    }

    var
        // Header state
        PH: Record "Purchase Header";
        CurrPO: Code[35];
        HeaderInited: Boolean;

        // Lines
        PL: Record "Purchase Line";

        // Lookups
        Vend: Record Vendor;
        ItemRef: Record "Item Reference";

        // Request page inputs
        RP_VendorNo: Code[20];
        RP_AllowVendorByName: Boolean;
        RP_DefaultLocation: Code[10];
        RP_AutoPost: Boolean;

    // ================= Header =================
    local procedure EnsurePOHeader(PONoTxt: Text)
    var
        DocDate: Date;
        DelivDate: Date;
        VendResolved: Boolean;
        VendNoLocal: Code[20];
    begin
        // Reuse current header if same PO number
        if HeaderInited and (CurrPO = CopyStr(PONoTxt, 1, 35)) then
            exit;

        // Resolve vendor
        VendResolved := false;
        if RP_VendorNo <> '' then begin
            if not Vend.Get(RP_VendorNo) then
                Error('Vendor %1 not found.', RP_VendorNo);
            VendNoLocal := Vend."No.";
            VendResolved := true;
        end else
            if RP_AllowVendorByName and (Supplier <> '') then begin
                Vend.Reset();
                Vend.SetRange(Name, CopyStr(Supplier, 1, MaxStrLen(Vend.Name)));
                if Vend.FindFirst() then begin
                    VendNoLocal := Vend."No.";
                    VendResolved := true;
                end;
            end;

        if not VendResolved then
            Error('Unable to resolve Vendor. Provide Vendor No. or enable "Resolve Vendor by Supplier Name" with a valid Supplier value.');

        DocDate := ParseDateSafe(DocumentDate);
        DelivDate := ParseDateSafe(DeliveryDate);

        Clear(PH);
        PH.Init();
        PH.Validate("Document Type", PH."Document Type"::Order);
        PH.Validate("Buy-from Vendor No.", VendNoLocal);

        // Map PONumber to Vendor Order No. and Your Reference
        if PONoTxt <> '' then begin
            PH.Validate("Vendor Order No.", CopyStr(PONoTxt, 1, MaxStrLen(PH."Vendor Order No.")));
            PH.Validate("Your Reference", CopyStr(PONoTxt, 1, MaxStrLen(PH."Your Reference")));
        end else
            Error('PONumber is required in the file.');

        if DocDate <> 0D then
            PH.Validate("Document Date", DocDate);

        // DeliveryDate -> Expected Receipt Date
        if DelivDate <> 0D then
            PH.Validate("Expected Receipt Date", DelivDate);

        if RP_DefaultLocation <> '' then
            PH.Validate("Location Code", RP_DefaultLocation);

        PH.Insert(true);

        CurrPO := CopyStr(PONoTxt, 1, 35);
        HeaderInited := true;
    end;

    // ================= Lines =================
    local procedure CreateLineFromRow()
    var
        QtyDec: Decimal;
        PriceDec: Decimal;
        NetAmtDec: Decimal;
        ItemNoRes: Code[20];
        Resolved: Boolean;
    begin
        if not HeaderInited then
            Error('Internal: purchase header not initialized.');

        Clear(PL);
        PL.Init();
        PL.Validate("Document Type", PH."Document Type");
        PL.Validate("Document No.", PH."No.");
        PL.Type := PL.Type::Item;

        // Resolve Item: 1) GTIN via Item Reference (Bar Code), 2) fallback ItemCode
        Resolved := false;

        if GTIN <> '' then begin
            ItemRef.Reset();
            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
            ItemRef.SetRange("Reference No.", GTIN);
            if ItemRef.FindFirst() then begin
                ItemNoRes := ItemRef."Item No.";
                Resolved := true;
            end;
        end;

        if (not Resolved) and (ItemCode <> '') then begin
            ItemNoRes := CopyStr(ItemCode, 1, 20);
            Resolved := true; // will validate; errors if invalid
        end;

        if not Resolved then
            Error('Unable to resolve Item. GTIN=%1, ItemCode=%2', GTIN, ItemCode);

        PL.Validate("No.", ItemNoRes);

        // Description (optional override)
        if Description <> '' then
            PL.Validate(Description, CopyStr(Description, 1, MaxStrLen(PL.Description)));

        // Quantity
        if not TryParseDecimal(Quantity, QtyDec) then
            QtyDec := 0;
        PL.Validate(Quantity, QtyDec);

        // UOM
        if MeasureUnit <> '' then
            PL.Validate("Unit of Measure Code", CopyStr(MeasureUnit, 1, 10));

        // Price (Direct Unit Cost on purchase)
        if TryParseDecimal(UnitPriceNetGross, PriceDec) then
            PL.Validate("Direct Unit Cost", PriceDec)
        else
            if TryParseDecimal(NetAmount, NetAmtDec) and (QtyDec <> 0) then
                PL.Validate("Direct Unit Cost", NetAmtDec / QtyDec);

        // Insert the line
        PL.Insert(true);
    end;

    // ================= Helpers =================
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

        // ISO or localized
        if Evaluate(D, DateTxt) then
            exit(D);

        // MM/DD/YYYY
        if (StrLen(DateTxt) = 10) and (CopyStr(DateTxt, 3, 1) = '/') then
            if Evaluate(D, CopyStr(DateTxt, 7, 4) + '-' + CopyStr(DateTxt, 1, 2) + '-' + CopyStr(DateTxt, 4, 2)) then
                exit(D);

        exit(0D);
    end;

    // ================= Lifecycle =================
    trigger OnPostXmlPort()
    var
        PurchPost: Codeunit "Purch.-Post";
    begin
        if RP_AutoPost and HeaderInited then begin
            PH.TestField("No.");
            PurchPost.Run(PH); // Receive + Invoice based on header flags
        end;
    end;
}