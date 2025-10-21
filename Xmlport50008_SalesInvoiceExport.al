xmlport 50008 "Sales Invoice Export" //50008
{
    Caption = 'Sales Invoice Export';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(SIHeader; "Sales Invoice Header")
            {
                XmlName = 'SalesInvoiceHeader';

                // ---------- Header fields ----------
                // Free-text EDI IDs (populate externally if you want)
                textelement(EDIID) { }
                textelement(EDIQualifier) { }
                textelement(EDIGroupID) { }

                fieldelement(InvoiceNumber; SIHeader."No.") { }
                fieldelement(InvoiceDate; SIHeader."Posting Date") { }

                // Remit-to: if you want real values, we’ll use Company Information
                textelement(RemitToName)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToName := CI.Name
                        else
                            RemitToName := '';
                    end;
                }
                textelement(RemitToAddr)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToAddr := CI.Address;
                    end;
                }
                textelement(RemitToCity)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToCity := CI.City;
                    end;
                }
                textelement(RemitToState)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToState := CI.County;
                    end;
                }
                textelement(RemitToZipCode)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToZipCode := CI."Post Code";
                    end;
                }
                textelement(RemitToCountry)
                {
                    trigger OnBeforePassVariable()
                    var
                        CI: Record "Company Information";
                    begin
                        if CI.Get() then
                            RemitToCountry := CI."Country/Region Code";
                    end;
                }

                fieldelement(BilltoCustomerID; SIHeader."Bill-to Customer No.") { }
                fieldelement(BilltoName; SIHeader."Bill-to Name") { }
                fieldelement(BilltoName2; SIHeader."Bill-to Name 2") { }
                fieldelement(BilltoAddr; SIHeader."Bill-to Address") { }
                fieldelement(BilltoAddr2; SIHeader."Bill-to Address 2") { }
                fieldelement(BilltoCity; SIHeader."Bill-to City") { }
                fieldelement(BilltoState; SIHeader."Bill-to County") { }
                fieldelement(BilltoZipCode; SIHeader."Bill-to Post Code") { }
                fieldelement(BilltoCountry; SIHeader."Bill-to Country/Region Code") { }

                fieldelement(ShiptoName; SIHeader."Ship-to Name") { }
                fieldelement(ShiptoName2; SIHeader."Ship-to Name 2") { }
                fieldelement(ShiptoAddr; SIHeader."Ship-to Address") { }
                fieldelement(ShiptoAddr2; SIHeader."Ship-to Address 2") { }
                fieldelement(ShiptoCity; SIHeader."Ship-to City") { }
                fieldelement(ShiptoState; SIHeader."Ship-to County") { }
                fieldelement(ShiptoZipCode; SIHeader."Ship-to Post Code") { }
                fieldelement(ShiptoCountry; SIHeader."Ship-to Country/Region Code") { }

                // Extra header values
                textelement(TaxIdent) { } // free text slot if needed by partner

                // These exist on posted invoice header in many tenants; if a field is missing, swap to GetHeaderFieldText()
                fieldelement(INCOTERMS; SIHeader.INCOTERMS) { }
                fieldelement(ShipVia; SIHeader."Shipment Method Code") { }
                fieldelement(DeliveryDate; SIHeader."Shipment Date") { }

                // PaymentTerm: your spec marks as Text; export the code value
                textelement(PaymentTerm)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PaymentTerm := SIHeader."Payment Terms Code";
                    end;
                }

                fieldelement(DueDate; SIHeader."Due Date") { }
                fieldelement(DiscountDueDate; SIHeader."Pmt. Discount Date") { }
                fieldelement(OurOrder; SIHeader."Order No.") { }

                // These may be customs in some tenants; use reflection helper if they don’t exist
                textelement(CSR)
                {
                    trigger OnBeforePassVariable()
                    begin
                        CSR := GetHeaderFieldText(SIHeader, 'CSR');
                    end;
                }
                fieldelement(Container; SIHeader."Container No.") { }
                fieldelement(SealNo; SIHeader."Seal No.") { }
                fieldelement(Temp; SIHeader."Temp Recorder No.") { }

                fieldelement(CustomerID; SIHeader."Sell-to Customer No.") { }
                fieldelement(PONumber; SIHeader."External Document No.") { }
                fieldelement(PODate; SIHeader."Document Date") { }

                // ---------- Lines ----------
                tableelement(SILine; "Sales Invoice Line")
                {
                    XmlName = 'SalesInvLine';
                    LinkTable = SIHeader;
                    LinkFields = "Document No." = FIELD("No.");

                    // PSMItemNo and SellUPC are text nodes in your spec
                    textelement(PSMItemNo) { } // leave blank unless you have a mapping

                    // “VendorItemNo” maps to line "No." per your spec
                    fieldelement(VendorItemNo; SILine."No.") { }

                    textelement(SellUPC)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            SellUPC := GetFirstBarcodeForItem(SILine."No.");
                        end;
                    }

                    // Brand may be custom — export via reflection for safety
                    textelement(Brand)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Brand := GetLineFieldText(SILine, 'Brand');
                        end;
                    }

                    fieldelement(Description; SILine.Description) { }

                    // PackSize is Text in your spec; try a common custom name, otherwise blank
                    textelement(PackSize)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            PackSize := GetLineFieldText(SILine, 'Case Count/Pack');
                        end;
                    }

                    // Weights, Pallets, Cubic are Text — try common names, else blank
                    textelement(NetWeight)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            NetWeight := GetLineFieldText(SILine, 'Net Weight');
                        end;
                    }
                    textelement(GrossWeight)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            GrossWeight := GetLineFieldText(SILine, 'Gross Weight');
                        end;
                    }
                    textelement(Pallets)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Pallets := GetLineFieldText(SILine, 'Total Pallets');
                        end;
                    }
                    textelement(Cubic)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Cubic := GetLineFieldText(SILine, 'Cubic');
                        end;
                    }

                    // Qty as text
                    textelement(Qty)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Qty := Format(SILine.Quantity);
                        end;
                    }

                    // UOM: prefer "Unit of Measure Code"; fallback to "Unit of Measure" via helper
                    textelement(UOM)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if SILine."Unit of Measure Code" <> '' then
                                UOM := SILine."Unit of Measure Code"
                            else
                                UOM := GetLineFieldText(SILine, 'Unit of Measure');
                        end;
                    }

                    // UnitPrice: posted sales invoice line uses "Unit Price"
                    textelement(UnitPrice)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            UnitPrice := Format(SILine."Unit Price");
                        end;
                    }

                    // Total: prefer "Line Amount" if present; else qty * unit price
                    textelement(Total)
                    {
                        trigger OnBeforePassVariable()
                        var
                            LAmtTxt: Text;
                            LAmtDec: Decimal;
                        begin
                            LAmtTxt := GetLineFieldText(SILine, 'Line Amount');
                            if (LAmtTxt <> '') and Evaluate(LAmtDec, LAmtTxt) then
                                Total := Format(LAmtDec)
                            else
                                Total := Format(Round(SILine.Quantity * SILine."Unit Price", 0.01, '='));
                        end;
                    }
                }

                // ---------- Header totals ----------
                // Two totals requested; we’ll output both with the same computed value (sum of line amounts).
                textelement(InvoiceTotal)
                {
                    trigger OnBeforePassVariable()
                    begin
                        InvoiceTotal := Format(GetHeaderTotalAmount(SIHeader));
                    end;
                }
                textelement(TotalInvAmt)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TotalInvAmt := Format(GetHeaderTotalAmount(SIHeader));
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
                    field(FilterNo; FilterNo) { ApplicationArea = All; Caption = 'Invoice No. filter'; }
                    field(FilterCust; FilterCust) { ApplicationArea = All; Caption = 'Customer No. filter'; }
                    field(FilterDateFrom; FilterDateFrom) { ApplicationArea = All; Caption = 'Posting Date from'; }
                    field(FilterDateTo; FilterDateTo) { ApplicationArea = All; Caption = 'Posting Date to'; }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if FilterNo <> '' then
            SIHeader.SetFilter("No.", FilterNo);
        if FilterCust <> '' then
            SIHeader.SetFilter("Sell-to Customer No.", FilterCust);
        if FilterDateFrom <> 0D then
            SIHeader.SetRange("Posting Date", FilterDateFrom, SelectMaxDate(FilterDateTo));
    end;

    var
        FilterNo: Code[20];
        FilterCust: Code[20];
        FilterDateFrom: Date;
        FilterDateTo: Date;

    // ---------- Helpers ----------
    local procedure GetHeaderFieldText(var H: Record "Sales Invoice Header"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(H);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Sales Invoice Header");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetLineFieldText(var L: Record "Sales Invoice Line"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(L);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Sales Invoice Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetHeaderTotalAmount(var H: Record "Sales Invoice Header"): Decimal
    var
        L: Record "Sales Invoice Line";
        SumAmt: Decimal;
        LAmtTxt: Text;
        LAmtDec: Decimal;
    begin
        SumAmt := 0;
        L.Reset();
        L.SetRange("Document No.", H."No.");
        if L.FindSet() then
            repeat
                LAmtTxt := GetLineFieldText(L, 'Line Amount');
                if (LAmtTxt <> '') and Evaluate(LAmtDec, LAmtTxt) then
                    SumAmt += LAmtDec
                else
                    SumAmt += Round(L.Quantity * L."Unit Price", 0.01, '=');
            until L.Next() = 0;
        exit(SumAmt);
    end;

    local procedure GetFirstBarcodeForItem(ItemNo: Code[20]): Text
    var
        Ref: Record "Item Reference";
    begin
        if ItemNo = '' then
            exit('');
        Ref.SetRange("Item No.", ItemNo);
        Ref.SetRange("Reference Type", Ref."Reference Type"::"Bar Code");
        if Ref.FindFirst() then
            exit(Ref."Reference No.");
        exit('');
    end;

    local procedure SelectMaxDate(Input: Date): Date
    begin
        if Input = 0D then
            exit(DMY2Date(31, 12, 9999));
        exit(Input);
    end;
}