xmlport 50026 "Import PO810 W/ Allow. Per CS" //50026
{
    Caption = 'Import PO810 W/ Allow. Per CS';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Single root element as required
        textelement(Root)
        {
            // Header markers/values (often repeated per line in flat EDI)
            textelement(PurchaseHeaderTxt) { XmlName = 'PurchaseHeader'; } // marker, not used programmatically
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

            // Repeating rows handled via Integer so we can run row logic once
            tableelement(Int; Integer)
            {
                AutoSave = false;

                // Line markers/values
                textelement(PurchaseLineTxt) { XmlName = 'PurchaseLine'; } // marker

                textelement(ItemNo) { }
                textelement(VendorItemNo) { } // your spec line was plain text; binding here still works
                textelement(Qty) { XmlName = 'Qty'; }
                textelement(UOM) { }
                textelement(UnitPrice) { }

                // Per-line allowance inputs
                textelement(AllowanceNode) { XmlName = 'Allowance'; }
                textelement(AllowanceTypeNode) { XmlName = 'AllowanceType'; }
                textelement(AllowanceDescNode) { XmlName = 'AllowanceDesc'; }
                textelement(AllowanceAmtNode) { XmlName = 'AllowanceAmt'; }
                textelement(AllowancePerCase) { }

                // Footer totals (read/ignored)
                textelement(InvoiceTotal) { }
                textelement(AllowanceTotal) { XmlName = 'Allowance'; }
                textelement(AllowanceTypeTotal) { XmlName = 'AllowanceType'; }
                textelement(AllowanceDescTotal) { XmlName = 'AllowanceDesc'; }
                textelement(AllowanceAmtTotal) { XmlName = 'AllowanceAmt'; }
                textelement(TotalInvAmt) { }

                trigger OnAfterGetRecord()
                begin
                    if RP_VendorNo = '' then
                        Error('Vendor No. is required on the request page.');

                    EnsurePIHeader(InvoiceNumber);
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
                        Caption = 'Vendor No.';
                        ApplicationArea = All;
                    }
                    field(RP_DefaultLocation; RP_DefaultLocation)
                    {
                        Caption = 'Default Location Code';
                        ApplicationArea = All;
                    }
                    field(RP_AutoPost; RP_AutoPost)
                    {
                        Caption = 'Post after import';
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    var
        // Header state
        PH: Record "Purchase Header";
        CurrInvNo: Code[35];
        HeaderInited: Boolean;

        // Lines & lookups
        PL: Record "Purchase Line";
        Vend: Record Vendor;
        ItemRef: Record "Item Reference";
        IUOM: Record "Item Unit of Measure";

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

        if not Vend.Get(RP_VendorNo) then
            Error('Vendor %1 not found.', RP_VendorNo);

        DocDate := ParseDateSafe(InvoiceDate);
        PODateVal := ParseDateSafe(PODate);

        Clear(PH);
        PH.Init();
        PH.Validate("Document Type", PH."Document Type"::Invoice);
        PH.Validate("Buy-from Vendor No.", Vend."No.");

        if InvoiceNoTxt = '' then
            Error('InvoiceNumber is required.');
        PH.Validate("Vendor Invoice No.", CopyStr(InvoiceNoTxt, 1, MaxStrLen(PH."Vendor Invoice No.")));

        if PONumber <> '' then
            PH.Validate("Your Reference", CopyStr(PONumber, 1, MaxStrLen(PH."Your Reference")));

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
        if RP_DefaultLocation <> '' then PH.Validate("Location Code", RP_DefaultLocation);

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
        PerCaseDec: Decimal;
        CasesDec: Decimal;
        QtyPerUOM: Decimal;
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

        // Resolve Item: 1) Vendor Item Reference (Vendor)  2) fallback ItemNo
        Resolved := false;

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

        if (not Resolved) and (ItemNo <> '') then begin
            ItemNoRes := CopyStr(ItemNo, 1, 20);
            Resolved := true; // will validate below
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

        // Direct Unit Cost from UnitPrice
        if TryParseDecimal(UnitPrice, PriceDec) then
            PL.Validate("Direct Unit Cost", PriceDec);

        // --------- Allowances ----------
        // a) Absolute Allowance Amount
        DiscAmtDec := 0;
        if TryParseDecimal(AllowanceAmtNode, PerCaseDec) then
            DiscAmtDec += PerCaseDec;

        // b) Allowance Per Case
        if TryParseDecimal(AllowancePerCase, PerCaseDec) then begin
            // Determine Qty per UOM to derive number of cases
            QtyPerUOM := GetQtyPerUOM(ItemNoRes, CopyStr(UOM, 1, 10));
            if QtyPerUOM > 0 then
                CasesDec := Round(QtyDec / QtyPerUOM, 0.00001)
            else
                CasesDec := QtyDec; // fallback: treat each unit as a case

            DiscAmtDec += PerCaseDec * CasesDec;
        end;

        if DiscAmtDec > 0 then
            PL.Validate("Line Discount Amount", DiscAmtDec);

        PL.Insert(true);
    end;

    // Qty per UOM lookup
    local procedure GetQtyPerUOM(ItemNoLocal: Code[20]; UOMCode: Code[10]) Result: Decimal
    begin
        Result := 0;
        if (ItemNoLocal = '') or (UOMCode = '') then
            exit(Result);

        IUOM.Reset();
        IUOM.SetRange("Item No.", ItemNoLocal);
        IUOM.SetRange(Code, UOMCode);
        if IUOM.FindFirst() then
            Result := IUOM."Qty. per Unit of Measure";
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