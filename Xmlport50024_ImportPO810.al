xmlport 50024 "Import PO810" //50024
{
    Caption = 'Import PO810';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Single root element
        textelement(Root)
        {
            // Each XML "row" processed via Integer tableelement
            tableelement(Int; Integer)
            {
                AutoSave = false;

                // ---- Header-ish nodes (often repeated per line in flat EDI feeds) ----
                textelement(PurchaseHeaderTxt) { XmlName = 'PurchaseHeader'; } // marker (not used programmatically)

                textelement(InvoiceNumber) { }
                textelement(InvoiceDate) { }
                textelement(ShiptoName) { }
                textelement(ShiptoAddr) { }
                textelement(ShiptoCity) { }
                textelement(ShiptoState) { }
                textelement(ShiptoZipCode) { }
                textelement(ShiptoCountry) { }
                textelement(PONumber) { }
                textelement(PODate) { }

                // ---- Line block ----
                textelement(PurchaseLineTxt) { XmlName = 'PurchaseLine'; } // marker

                textelement(ItemNo) { }
                textelement(VendorItemNo) { } // bound even without <...> in your spec
                textelement(Qty) { XmlName = 'Qty'; }
                textelement(UOM) { }
                textelement(UnitPrice) { }

                // Per-line allowance
                textelement(Allowance) { }   // marker
                textelement(AllowanceType) { }   // kept for reference
                textelement(AllowanceDesc) { }   // kept for reference
                textelement(AllowanceAmt) { }   // numeric -> Line Discount Amount

                // Footer/total nodes (read but ignored for posting)
                textelement(InvoiceTotal) { }

                textelement(AllowanceTotal) { XmlName = 'Allowance'; }
                textelement(AllowanceTypeTotal) { XmlName = 'AllowanceType'; }
                textelement(AllowanceDescTotal) { XmlName = 'AllowanceDesc'; }
                textelement(AllowanceAmtTotal) { XmlName = 'AllowanceAmt'; }

                textelement(TotalInvAmt) { }

                // === Correct trigger for import row processing ===
                trigger OnAfterGetRecord()
                begin
                    // Guard: need a vendor
                    if RP_VendorNo = '' then
                        Error('Default Vendor No. is required on the request page.');

                    // 1) Ensure header exists/initialized for this invoice
                    EnsurePIHeader(InvoiceNumber);

                    // 2) Create the line from current row values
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
                    }
                    field(RP_DefaultLocation; RP_DefaultLocation)
                    {
                        ApplicationArea = All;
                        Caption = 'Default Location Code';
                    }
                    field(RP_AutoPost; RP_AutoPost)
                    {
                        ApplicationArea = All;
                        Caption = 'Post after import';
                    }
                }
            }
        }
    }

    var
        // State for current invoice
        CurrInvNo: Code[35];
        HeaderInited: Boolean;
        PH: Record "Purchase Header";
        PL: Record "Purchase Line";

        // Lookups
        Vend: Record Vendor;
        ItemRef: Record "Item Reference";

        // Request page inputs
        RP_VendorNo: Code[20];
        RP_DefaultLocation: Code[10];
        RP_AutoPost: Boolean;

    // ================= Header =================
    local procedure EnsurePIHeader(InvoiceNoTxt: Text)
    var
        DocDate: Date;
        PODateVal: Date;
    begin
        if HeaderInited and (CurrInvNo = CopyStr(InvoiceNoTxt, 1, 35)) then
            exit;

        // New header
        HeaderInited := false;

        if not Vend.Get(RP_VendorNo) then
            Error('Vendor %1 not found.', RP_VendorNo);

        DocDate := ParseDateSafe(InvoiceDate);
        PODateVal := ParseDateSafe(PODate);

        Clear(PH);
        PH.Init();
        PH.Validate("Document Type", PH."Document Type"::Invoice);
        PH.Validate("Buy-from Vendor No.", Vend."No.");

        // External refs
        if InvoiceNoTxt = '' then
            Error('InvoiceNumber is required in the file.');
        PH.Validate("Vendor Invoice No.", CopyStr(InvoiceNoTxt, 1, MaxStrLen(PH."Vendor Invoice No.")));

        if PONumber <> '' then
            PH.Validate("Your Reference", CopyStr(PONumber, 1, MaxStrLen(PH."Your Reference"))); // or "External Document No." if preferred

        // Dates
        if DocDate <> 0D then
            PH.Validate("Posting Date", DocDate);
        if PODateVal <> 0D then
            PH.Validate("Document Date", PODateVal);

        // Ship-to (optional)
        if ShiptoName <> '' then PH."Ship-to Name" := CopyStr(ShiptoName, 1, MaxStrLen(PH."Ship-to Name"));
        if ShiptoAddr <> '' then PH."Ship-to Address" := CopyStr(ShiptoAddr, 1, MaxStrLen(PH."Ship-to Address"));
        if ShiptoCity <> '' then PH."Ship-to City" := CopyStr(ShiptoCity, 1, MaxStrLen(PH."Ship-to City"));
        if ShiptoState <> '' then PH."Ship-to County" := CopyStr(ShiptoState, 1, MaxStrLen(PH."Ship-to County"));
        if ShiptoZipCode <> '' then PH."Ship-to Post Code" := CopyStr(ShiptoZipCode, 1, MaxStrLen(PH."Ship-to Post Code"));
        if ShiptoCountry <> '' then PH."Ship-to Country/Region Code" := CopyStr(ShiptoCountry, 1, MaxStrLen(PH."Ship-to Country/Region Code"));

        if RP_DefaultLocation <> '' then
            PH.Validate("Location Code", RP_DefaultLocation);

        PH.Insert(true);

        CurrInvNo := CopyStr(InvoiceNoTxt, 1, 35);
        HeaderInited := true;
    end;

    // ================= Lines =================
    local procedure CreateLineFromRow()
    var
        QtyDec: Decimal;
        PriceDec: Decimal;
        DiscAmtDec: Decimal;
        ItemNoRes: Code[20];
        Resolved: Boolean;
    begin
        if not HeaderInited then
            Error('Internal: header not initialized.');

        Clear(PL);
        PL.Init();
        PL.Validate("Document Type", PH."Document Type");
        PL.Validate("Document No.", PH."No.");
        PL.Type := PL.Type::Item;

        // Resolve Item:
        Resolved := false;

        // 1) VendorItemNo via Item Reference (Vendor)
        if VendorItemNo <> '' then begin
            ItemRef.Reset();
            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::Vendor);
            ItemRef.SetRange("Reference Type No.", RP_VendorNo);
            ItemRef.SetRange("Reference No.", VendorItemNo);
            if ItemRef.FindFirst() then begin
                ItemNoRes := ItemRef."Item No.";
                Resolved := true;
            end;
        end;

        // 2) Fallback: ItemNo directly
        if (not Resolved) and (ItemNo <> '') then begin
            ItemNoRes := CopyStr(ItemNo, 1, 20);
            Resolved := true; // will validate; errors if invalid item
        end;

        if not Resolved then
            Error('Unable to resolve Item. VendorItemNo=%1, ItemNo=%2', VendorItemNo, ItemNo);

        PL.Validate("No.", ItemNoRes);

        // Quantity
        if not TryParseDecimal(Qty, QtyDec) then
            QtyDec := 0;
        PL.Validate(Quantity, QtyDec);

        // UOM
        if UOM <> '' then
            PL.Validate("Unit of Measure Code", CopyStr(UOM, 1, 10));

        // Unit Price (Direct Unit Cost on purchase)
        if TryParseDecimal(UnitPrice, PriceDec) then
            PL.Validate("Direct Unit Cost", PriceDec);

        // Per-line Allowance -> Line Discount Amount
        if TryParseDecimal(AllowanceAmt, DiscAmtDec) then begin
            if DiscAmtDec > 0 then
                PL.Validate("Line Discount Amount", DiscAmtDec);
        end;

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

        // ISO / natural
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
            PurchPost.Run(PH);
        end;
    end;
}