xmlport 50007 "EDI 850 Purchase Order" //50007
{
    Caption = 'EDI 850 Purchase Order';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(PurchHeader; "Purchase Header")
            {
                XmlName = 'PurchaseHeader';
                SourceTableView = where("Document Type" = const(Order));

                // ----- Header elements -----
                textelement(EDIID) { }
                textelement(EDIQualifier) { }
                textelement(EDIGroupID) { }

                fieldelement(PurchaseOrderNum; PurchHeader."No.") { }
                fieldelement(PurchaserOrderDate; PurchHeader."Document Date") { }

                fieldelement(BuyFromVendorID; PurchHeader."Buy-from Vendor No.") { }
                fieldelement(BuyFromVendorName; PurchHeader."Buy-from Vendor Name") { }
                fieldelement(BuyFromAddress; PurchHeader."Buy-from Address") { }
                fieldelement(BuyFromAddress2; PurchHeader."Buy-from Address 2") { }
                fieldelement(BuyFromCity; PurchHeader."Buy-from City") { }
                fieldelement(BuyFromState; PurchHeader."Buy-from County") { }
                fieldelement(BuyFromPostCode; PurchHeader."Buy-from Post Code") { }
                fieldelement(BuyFromCountry; PurchHeader."Buy-from Country/Region Code") { }

                textelement(ShiptoCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        ShiptoCode := PurchHeader."Ship-to Code";
                    end;
                }

                fieldelement(ShipToName; PurchHeader."Ship-to Name") { }
                fieldelement(ShipToAddress; PurchHeader."Ship-to Address") { }
                fieldelement(ShipToAddress2; PurchHeader."Ship-to Address 2") { }
                fieldelement(ShipToCity; PurchHeader."Ship-to City") { }
                fieldelement(ShipToState; PurchHeader."Ship-to County") { }
                fieldelement(ShipToPostCode; PurchHeader."Ship-to Post Code") { }
                fieldelement(ShipToCountry; PurchHeader."Ship-to Country/Region Code") { }

                // Potentially custom fields via safe lookup
                textelement(TaxIdentType)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TaxIdentType := GetHeaderFieldText(PurchHeader, 'Tax Ident Type');
                    end;
                }

                fieldelement(ShipVia; PurchHeader."Shipment Method Code") { }

                textelement(PickupDate)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PickupDate := GetHeaderFieldText(PurchHeader, 'Pickup Date');
                    end;
                }

                fieldelement(PaymentTerms; PurchHeader."Payment Terms Code") { }
                textelement(ConfirmTo) { }

                textelement(PalletLabel)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PalletLabel := GetHeaderFieldText(PurchHeader, 'Pallet Label');
                    end;
                }

                fieldelement(Buyer; PurchHeader."Purchaser Code") { }
                textelement(PhoneNo) { }

                // ----- Purchase lines -----
                tableelement(PurchLine; "Purchase Line")
                {
                    XmlName = 'PurchaseLine';

                    // Link child lines to header
                    LinkTable = PurchHeader;
                    LinkFields = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");

                    fieldelement(LineNo; PurchLine."Line No.") { }

                    textelement(ItemNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if PurchLine.Type = PurchLine.Type::Item then
                                ItemNo := PurchLine."No."
                            else
                                ItemNo := '';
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

                    // Purchase unit price is "Direct Unit Cost"
                    textelement(UnitPrice)
                    {
                        trigger OnBeforePassVariable()
                        var
                            ValTxt: Text;
                        begin
                            ValTxt := GetLineFieldText(PurchLine, 'Direct Unit Cost');
                            if ValTxt = '' then
                                ValTxt := Format(PurchLine."Direct Unit Cost");
                            UnitPrice := ValTxt;
                        end;
                    }

                    // Total line price: prefer "Line Amount", else qty * direct unit cost
                    textelement(TotalPrice)
                    {
                        trigger OnBeforePassVariable()
                        var
                            LAmtTxt: Text;
                            LAmtDec: Decimal;
                        begin
                            LAmtTxt := GetLineFieldText(PurchLine, 'Line Amount');
                            if (LAmtTxt <> '') and Evaluate(LAmtDec, LAmtTxt) then
                                TotalPrice := Format(LAmtDec)
                            else
                                TotalPrice := Format(Round(PurchLine.Quantity * PurchLine."Direct Unit Cost", 0.01, '='));
                        end;
                    }
                }

                // ----- Message / description-only lines -----
                tableelement(PurchLineMsg; "Purchase Line")
                {
                    XmlName = 'Message';

                    LinkTable = PurchHeader;
                    LinkFields = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                    // Typical convention: Type = blank for comment/desc-only
                    SourceTableView = where(Type = const(" "));

                    textelement(MSG)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            MSG := PurchLineMsg.Description;
                        end;
                    }
                }

                // ----- Header total amount -----
                textelement(TotalAmount)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TotalAmount := Format(GetHeaderTotalAmount(PurchHeader));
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
                    field(FilterNo; FilterNo) { ApplicationArea = All; Caption = 'Purchase Order No. filter'; }
                    field(FilterVendor; FilterVendor) { ApplicationArea = All; Caption = 'Buy-from Vendor No. filter'; }
                    field(FilterDateFrom; FilterDateFrom) { ApplicationArea = All; Caption = 'Document Date from'; }
                    field(FilterDateTo; FilterDateTo) { ApplicationArea = All; Caption = 'Document Date to'; }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if FilterNo <> '' then
            PurchHeader.SetFilter("No.", FilterNo);
        if FilterVendor <> '' then
            PurchHeader.SetFilter("Buy-from Vendor No.", FilterVendor);
        if FilterDateFrom <> 0D then
            PurchHeader.SetRange("Document Date", FilterDateFrom, SelectMaxDate(FilterDateTo));
    end;

    var
        FilterNo: Code[20];
        FilterVendor: Code[20];
        FilterDateFrom: Date;
        FilterDateTo: Date;

    // ===== Helpers =====

    local procedure GetHeaderFieldText(var PH: Record "Purchase Header"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(PH);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Header");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetLineFieldText(var PL: Record "Purchase Line"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(PL);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetHeaderTotalAmount(var PH: Record "Purchase Header"): Decimal
    var
        PL: Record "Purchase Line";
        SumAmt: Decimal;
        LAmtTxt: Text;
        LAmtDec: Decimal;
    begin
        SumAmt := 0;
        PL.Reset();
        PL.SetRange("Document Type", PH."Document Type");
        PL.SetRange("Document No.", PH."No.");
        if PL.FindSet() then
            repeat
                LAmtTxt := GetLineFieldText(PL, 'Line Amount');
                if (LAmtTxt <> '') and Evaluate(LAmtDec, LAmtTxt) then
                    SumAmt += LAmtDec
                else
                    SumAmt += Round(PL.Quantity * PL."Direct Unit Cost", 0.01, '=');
            until PL.Next() = 0;
        exit(SumAmt);
    end;

    local procedure SelectMaxDate(Input: Date): Date
    begin
        if Input = 0D then
            exit(DMY2Date(31, 12, 9999));
        exit(Input);
    end;
}