xmlport 50014 "EDI 856 Ship Notice/Manifest" //50014
{
    Caption = 'EDI 856 Ship Notice/Manifest';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Root node named exactly <POConfirmation>
        textelement(POConfirmation)
        {
            tableelement(ShptHdr; "Sales Shipment Header")
            {
                // One XML "row" (DTL group) will be emitted per shipment line
                // Header-level nodes (constant per header)
                textelement(DTL) { } // partner requires this literal node; left empty unless you want a constant

                // ----- Header nodes -----
                textelement(PONumber)
                {
                    trigger OnBeforePassVariable()
                    begin
                        // Use External Document No. if present, else Order No.
                        if ShptHdr."External Document No." <> '' then
                            PONumber := ShptHdr."External Document No."
                        else
                            PONumber := ShptHdr."Order No.";
                    end;
                }

                textelement(BOL)
                {
                    trigger OnBeforePassVariable()
                    begin
                        // Try common field names safely; blanks if not found
                        BOL := GetHeaderFieldText(ShptHdr, 'BOL');
                        if BOL = '' then
                            BOL := GetHeaderFieldText(ShptHdr, 'Bill of Lading No.');
                    end;
                }

                textelement(ShippingDate)
                {
                    trigger OnBeforePassVariable()
                    begin
                        ShippingDate := Format(ShptHdr."Posting Date");
                    end;
                }

                // Pallet-related (commonly custom)
                textelement(MasterPalletCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        MasterPalletCode := GetHeaderFieldText(ShptHdr, 'Master Pallet Code');
                    end;
                }
                textelement(MasterPalletNumber)
                {
                    trigger OnBeforePassVariable()
                    begin
                        MasterPalletNumber := GetHeaderFieldText(ShptHdr, 'Master Pallet Number');
                    end;
                }
                textelement(PalletCode)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PalletCode := GetHeaderFieldText(ShptHdr, 'Pallet Code');
                    end;
                }
                textelement(NoOfPallets)
                {
                    trigger OnBeforePassVariable()
                    begin
                        NoOfPallets := GetHeaderFieldText(ShptHdr, 'No. of Pallets');
                    end;
                }
                textelement(NoOfCartonsPerPallet)
                {
                    trigger OnBeforePassVariable()
                    begin
                        NoOfCartonsPerPallet := GetHeaderFieldText(ShptHdr, 'No. of Cartons per Pallet');
                    end;
                }
                textelement(NoEachesPerCarton)
                {
                    trigger OnBeforePassVariable()
                    begin
                        NoEachesPerCarton := GetHeaderFieldText(ShptHdr, 'No. Eaches per Carton');
                    end;
                }

                // ----- Lines -----
                tableelement(ShptLine; "Sales Shipment Line")
                {
                    LinkTable = ShptHdr;
                    LinkFields = "Document No." = FIELD("No.");
                    // Only item lines
                    SourceTableView = where(Type = const(Item));

                    // Each of the following nodes is emitted per line
                    textelement(LineNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            LineNo := Format(ShptLine."Line No.");
                        end;
                    }

                    textelement(UPCcode)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            UPCcode := GetFirstBarcodeForItem(ShptLine."No.");
                        end;
                    }

                    textelement(ItemNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ItemNo := ShptLine."No.";
                        end;
                    }

                    // Lot info (best-effort from ILE)
                    textelement(LotCode)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            LotCode := TryGetLotNo(ShptHdr, ShptLine);
                        end;
                    }
                    textelement(LotNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            LotNo := LotCode; // same value unless your partner needs a different mapping
                        end;
                    }

                    textelement(Qty)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Qty := Format(ShptLine.Quantity);
                        end;
                    }

                    textelement(UOM)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if ShptLine."Unit of Measure Code" <> '' then
                                UOM := ShptLine."Unit of Measure Code"
                            else
                                UOM := GetLineFieldText(ShptLine, 'Unit of Measure');
                        end;
                    }

                    textelement(ItemQtyShippedTotal)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ItemQtyShippedTotal := Format(GetTotalQtyForItem(ShptHdr, ShptLine."No."));
                        end;
                    }

                    // Expiration (best-effort if you track it)
                    textelement(ExpirationDateCode)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            // If you have an expiration code scheme, put it here; left blank by default
                            ExpirationDateCode := '';
                        end;
                    }
                    textelement(ExpirationDate)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ExpirationDate := TryGetExpirationDate(ShptHdr, ShptLine);
                        end;
                    }

                    textelement(LineWeight)
                    {
                        trigger OnBeforePassVariable()
                        var
                            WTxt: Text;
                        begin
                            // Try common custom field names; blank if not found
                            WTxt := GetLineFieldText(ShptLine, 'Net Weight');
                            if WTxt = '' then
                                WTxt := GetLineFieldText(ShptLine, 'Gross Weight');
                            LineWeight := WTxt;
                        end;
                    }

                    textelement(PlantNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            PlantNo := GetHeaderFieldText(ShptHdr, 'Plant No.');
                            if PlantNo = '' then
                                PlantNo := GetHeaderFieldText(ShptHdr, 'Location Code');
                        end;
                    }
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
                    field(ShipNoFilter; ShipNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Shipment No. filter';
                        ToolTip = 'Filter Sales Shipment Header by Document No.';
                    }
                    field(DateFrom; DateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date from';
                    }
                    field(DateTo; DateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date to';
                    }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if ShipNoFilter <> '' then
            ShptHdr.SetFilter("No.", ShipNoFilter);
        if DateFrom <> 0D then
            ShptHdr.SetRange("Posting Date", DateFrom, SelectMaxDate(DateTo));
    end;

    var
        ShipNoFilter: Code[20];
        DateFrom: Date;
        DateTo: Date;

    // ================= Helpers =================

    // Safe field fetchers (works even if custom fields don't exist)
    local procedure GetHeaderFieldText(var H: Record "Sales Shipment Header"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(H);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Sales Shipment Header");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure GetLineFieldText(var L: Record "Sales Shipment Line"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(L);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Sales Shipment Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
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

    local procedure TryGetLotNo(var H: Record "Sales Shipment Header"; var L: Record "Sales Shipment Line"): Text
    var
        ILE: Record "Item Ledger Entry";
    begin
        // Best-effort: find ILE for this document & item
        ILE.SetRange("Document Type", ILE."Document Type"::"Sales Shipment");
        ILE.SetRange("Document No.", H."No.");
        ILE.SetRange("Item No.", L."No.");
        if ILE.FindFirst() then
            exit(ILE."Lot No.");
        exit('');
    end;

    local procedure TryGetExpirationDate(var H: Record "Sales Shipment Header"; var L: Record "Sales Shipment Line"): Text
    var
        ILE: Record "Item Ledger Entry";
    begin
        ILE.SetRange("Document Type", ILE."Document Type"::"Sales Shipment");
        ILE.SetRange("Document No.", H."No.");
        ILE.SetRange("Item No.", L."No.");
        if ILE.FindFirst() then
            exit(Format(ILE."Expiration Date"));
        exit('');
    end;

    local procedure GetTotalQtyForItem(var H: Record "Sales Shipment Header"; ItemNo: Code[20]): Decimal
    var
        L: Record "Sales Shipment Line";
        SumQty: Decimal;
    begin
        SumQty := 0;
        if ItemNo = '' then
            exit(0);
        L.SetRange("Document No.", H."No.");
        L.SetRange(Type, L.Type::Item);
        L.SetRange("No.", ItemNo);
        if L.FindSet() then
            repeat
                SumQty += L.Quantity;
            until L.Next() = 0;
        exit(SumQty);
    end;

    local procedure SelectMaxDate(Input: Date): Date
    begin
        if Input = 0D then
            exit(DMY2Date(31, 12, 9999));
        exit(Input);
    end;
}