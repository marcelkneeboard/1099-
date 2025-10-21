xmlport 50016 "EDI 850 Purchase Order v 1.01Y" //50016
{
    Caption = 'EDI 850 Purchase Order v 1.01Y';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(PurchHdr; "Purchase Header")
            {
                XmlName = 'PurchaseHeader';
                SourceTableView = where("Document Type" = const(Order));

                // -------- Header EDI identifiers (text nodes) --------
                textelement(EDIID) { } // set from request page in OnPreXmlPort
                textelement(EDIQualifier) { }
                textelement(EDIGroupID) { }

                // -------- Header mapped fields --------
                fieldelement(PurchaseOrderNum; PurchHdr."No.") { }
                fieldelement(PurchaserOrderDate; PurchHdr."Document Date") { }
                fieldelement(BuyFromVendorID; PurchHdr."Buy-from Vendor No.") { }
                fieldelement(BuyFromVendorName; PurchHdr."Buy-from Vendor Name") { }
                fieldelement(BuyFromAddress; PurchHdr."Buy-from Address") { }
                fieldelement(BuyFromAddress2; PurchHdr."Buy-from Address 2") { }
                fieldelement(BuyFromCity; PurchHdr."Buy-from City") { }
                fieldelement(BuyFromState; PurchHdr."Buy-from County") { }
                fieldelement(BuyFromPostCode; PurchHdr."Buy-from Post Code") { }
                fieldelement(BuyFromCountry; PurchHdr."Buy-from Country/Region Code") { }

                // ShiptoCode is text in your spec; map from header if available
                textelement(ShiptoCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        ShiptoCode := PurchHdr."Ship-to Code";
                    end;
                }

                fieldelement(ShipToName; PurchHdr."Ship-to Name") { }
                fieldelement(ShipToAddress; PurchHdr."Ship-to Address") { }
                fieldelement(ShipToAddress2; PurchHdr."Ship-to Address 2") { }
                fieldelement(ShipToCity; PurchHdr."Ship-to City") { }
                fieldelement(ShipToState; PurchHdr."Ship-to County") { }
                fieldelement(ShipToPostCode; PurchHdr."Ship-to Post Code") { }
                fieldelement(ShipToCountry; PurchHdr."Ship-to Country/Region Code") { }

                // Additional header text nodes
                textelement(TaxIdentType) { } // set from request page
                fieldelement(ShipVia; PurchHdr."Shipment Method Code") { }

                // Non-standard header fields: safe best-effort getters
                textelement(PickupDate)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PickupDate := GetHeaderFieldText(PurchHdr, 'Pickup Date');
                    end;
                }
                textelement(PaymentTerms)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PaymentTerms := PurchHdr."Payment Terms Code";
                    end;
                }
                textelement(ConfirmTo) { }    // set from request page
                textelement(PalletLabel)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PalletLabel := GetHeaderFieldText(PurchHdr, 'Pallet Label');
                    end;
                }
                fieldelement(Buyer; PurchHdr."Purchaser Code") { }
                textelement(PhoneNo) { }      // set from request page

                // ========== Lines ==========
                tableelement(PurchLine; "Purchase Line")
                {
                    XmlName = 'PurchaseLine';
                    LinkTable = PurchHdr;
                    LinkFields = "Document Type" = FIELD("Document Type"),
                                 "Document No." = FIELD("No.");
                    SourceTableView = where(Type = const(Item));

                    textelement(ItemNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ItemNo := PurchLine."No.";
                        end;
                    }
                    fieldelement(VendorItemNo; PurchLine."Vendor Item No.") { }
                    textelement(Brand)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Brand := GetLineFieldText(PurchLine, 'Brand');
                        end;
                    }
                    fieldelement(Description; PurchLine.Description) { }
                    textelement(PackSize)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            PackSize := GetLineFieldText(PurchLine, 'Case Count/Pack');
                        end;
                    }
                    textelement(VendorShelfLife)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            VendorShelfLife := GetLineFieldText(PurchLine, 'Vendor Guar. Shelf Life');
                        end;
                    }
                    textelement(OrderQty)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            OrderQty := Format(PurchLine.Quantity);
                        end;
                    }
                    textelement(UOM)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if PurchLine."Unit of Measure Code" <> '' then
                                UOM := PurchLine."Unit of Measure Code"
                            else
                                UOM := GetLineFieldText(PurchLine, 'Unit of Measure');
                        end;
                    }
                    textelement(Pallet)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Pallet := GetLineFieldText(PurchLine, 'Total Pallets');
                        end;
                    }
                    textelement(UnitPrice)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            UnitPrice := Format(PurchLine."Direct Unit Cost");
                        end;
                    }
                    textelement(TotalPrice)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            TotalPrice := Format(PurchLine."Line Amount");
                        end;
                    }
                }

                // ===== Message block (non-Item lines) =====
                tableelement(PurchLine2; "Purchase Line")
                {
                    XmlName = 'Message';
                    LinkTable = PurchHdr;
                    LinkFields = "Document Type" = FIELD("Document Type"),
                                 "Document No." = FIELD("No.");
                    SourceTableView = where(Type = filter(<> Item));

                    textelement(MSG)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            MSG := PurchLine2.Description;
                        end;
                    }
                }

                // ===== TotalAmount (text) at the end of header =====
                textelement(TotalAmount)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TotalAmount := Format(CalcTotalAmount(PurchHdr));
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
                group(Filters)
                {
                    field(VendorFilter; VendorFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Buy-from Vendor No. filter';
                    }
                    field(POFilter; POFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'PO No. filter';
                    }
                    field(DateFrom; DateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'Document Date from';
                    }
                    field(DateTo; DateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'Document Date to';
                    }
                }
                group(EDIHeader)
                {
                    Caption = 'EDI Header Values';
                    field(EDIID_In; EDIID_In) { ApplicationArea = All; Caption = 'EDIID'; }
                    field(EDIQualifier_In; EDIQualifier_In) { ApplicationArea = All; Caption = 'EDI Qualifier'; }
                    field(EDIGroupID_In; EDIGroupID_In) { ApplicationArea = All; Caption = 'EDI Group ID'; }
                    field(TaxIdentType_In; TaxIdentType_In) { ApplicationArea = All; Caption = 'Tax Ident Type'; }
                    field(ConfirmTo_In; ConfirmTo_In) { ApplicationArea = All; Caption = 'Confirm To'; }
                    field(PhoneNo_In; PhoneNo_In) { ApplicationArea = All; Caption = 'Phone No.'; }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if VendorFilter <> '' then
            PurchHdr.SetFilter("Buy-from Vendor No.", VendorFilter);
        if POFilter <> '' then
            PurchHdr.SetFilter("No.", POFilter);
        if DateFrom <> 0D then
            PurchHdr.SetRange("Document Date", DateFrom, SelectMaxDate(DateTo));

        // Assign request-page values directly to textelement variables
        EDIID := EDIID_In;
        EDIQualifier := EDIQualifier_In;
        EDIGroupID := EDIGroupID_In;
        TaxIdentType := TaxIdentType_In;
        ConfirmTo := ConfirmTo_In;
        PhoneNo := PhoneNo_In;
    end;

    var
        // Filters
        VendorFilter: Code[20];
        POFilter: Code[20];
        DateFrom: Date;
        DateTo: Date;

        // Request values (inputs only)
        EDIID_In: Text[50];
        EDIQualifier_In: Text[50];
        EDIGroupID_In: Text[50];
        TaxIdentType_In: Text[50];
        ConfirmTo_In: Text[80];
        PhoneNo_In: Text[50];

    // ================= Helpers =================

    local procedure GetHeaderFieldText(var H: Record "Purchase Header"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(H);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Header");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetLineFieldText(var L: Record "Purchase Line"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(L);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure CalcTotalAmount(var H: Record "Purchase Header"): Decimal
    var
        L: Record "Purchase Line";
        SumAmt: Decimal;
    begin
        SumAmt := 0;
        L.SetRange("Document Type", H."Document Type");
        L.SetRange("Document No.", H."No.");
        if L.FindSet() then
            repeat
                SumAmt += L."Line Amount";
            until L.Next() = 0;
        exit(SumAmt);
    end;

    local procedure SelectMaxDate(Input: Date): Date
    begin
        if Input = 0D then
            exit(DMY2Date(31, 12, 9999));
        exit(Input);
    end;
}