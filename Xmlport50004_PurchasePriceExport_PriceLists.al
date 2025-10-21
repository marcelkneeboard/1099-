xmlport 50004 "Purchase Export (Price Lists)" //50004
{
    Caption = 'Purchase Price Export (Price Lists)';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(PriceExport)
        {
            tableelement(PLL; "Price List Line")
            {
                // Match your node name
                XmlName = 'Item';

                // Default filters (Purchase/Vendor/Item). You can still refine on request page.
                SourceTableView =
                    where("Price Type" = const(Purchase),
                          "Source Type" = const(Vendor),
                          "Asset Type" = const(Item));

                // --- Output elements ---

                // ItemNo from Asset No.
                fieldelement(ItemNo; PLL."Asset No.") { }

                // VendorNo from Source No.
                fieldelement(VendorNo; PLL."Source No.") { }

                fieldelement(CurrencyCode; PLL."Currency Code") { }

                fieldelement(StartingDate; PLL."Starting Date") { }

                // DirectUnitCost needs to read the numeric amount field (name differs by version).
                // We expose it as text via OnBeforePassVariable.
                textelement(DirectUnitCost)
                {
                    trigger OnBeforePassVariable()
                    var
                        Amt: Decimal;
                    begin
                        Amt := GetPriceAmountFlexible(PLL);
                        DirectUnitCost := Format(Amt);
                    end;
                }

                fieldelement(MinimumQuantity; PLL."Minimum Quantity") { }

                fieldelement(UnitofMeasure; PLL."Unit of Measure Code") { }

                // Brand and Description from Item
                textelement(Brand)
                {
                    trigger OnBeforePassVariable()
                    begin
                        Brand := GetItemBrand(PLL."Asset No.");
                    end;
                }

                textelement(ItemDescription)
                {
                    trigger OnBeforePassVariable()
                    var
                        Itm: Record Item;
                    begin
                        if Itm.Get(PLL."Asset No.") then
                            ItemDescription := Itm.Description
                        else
                            ItemDescription := '';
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
                    field(PriceListCode; PriceListCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Price List Code (optional)';
                        ToolTip = 'Filter export to a specific Price List Code.';
                    }
                    field(FilterVendorNo; FilterVendorNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor No. (optional)';
                        ToolTip = 'Filter by Vendor No. (Source No.).';
                    }
                    field(FilterItemNo; FilterItemNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Item No. (optional)';
                        ToolTip = 'Filter by Item No. (Asset No.).';
                    }
                    field(FilterCurrency; FilterCurrency)
                    {
                        ApplicationArea = All;
                        Caption = 'Currency Code (optional)';
                        ToolTip = 'Filter by Currency Code.';
                    }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        // Apply request page filters (all optional)
        if PriceListCode <> '' then
            PLL.SetRange("Price List Code", PriceListCode);
        if FilterVendorNo <> '' then
            PLL.SetRange("Source No.", FilterVendorNo);
        if FilterItemNo <> '' then
            PLL.SetRange("Asset No.", FilterItemNo);
        if FilterCurrency <> '' then
            PLL.SetRange("Currency Code", FilterCurrency);
    end;

    var
        PriceListCode: Code[20];
        FilterVendorNo: Code[20];
        FilterItemNo: Code[20];
        FilterCurrency: Code[10];

    // ---- Helpers ----

    // Reads the amount field regardless of your version's field name:
    // tries: Amount, Price Amount, Unit Price/Discount Amount
    local procedure GetPriceAmountFlexible(var PLLx: Record "Price List Line"): Decimal
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FieldMeta: Record Field;
        TableId: Integer;
        CandidateNames: array[3] of Text[80];
        i: Integer;
    begin
        CandidateNames[1] := 'Amount';
        CandidateNames[2] := 'Price Amount';
        CandidateNames[3] := 'Unit Price/Discount Amount';

        RRef.GetTable(PLLx);
        TableId := Database::"Price List Line";

        for i := 1 to ArrayLen(CandidateNames) do begin
            Clear(FieldMeta);
            FieldMeta.Reset();
            FieldMeta.SetRange(TableNo, TableId);
            FieldMeta.SetRange(FieldName, CandidateNames[i]);
            if FieldMeta.FindFirst() then begin
                FRef := RRef.Field(FieldMeta."No.");
                exit(FRef.Value);
            end;
        end;

        // If nothing matched, return 0 to avoid compile/runtime errors
        exit(0);
    end;

    // Returns Item.Brand if such a field exists; otherwise returns ''
    local procedure GetItemBrand(ItemNo: Code[20]): Text
    var
        Itm: Record Item;
        RRef: RecordRef;
        FRef: FieldRef;
        FieldMeta: Record Field;
        BrandFieldName: Text[80];
    begin
        BrandFieldName := 'Brand'; // your environment appears to have this; if not, we return ''
        if not Itm.Get(ItemNo) then
            exit('');

        RRef.GetTable(Itm);
        FieldMeta.Reset();
        FieldMeta.SetRange(TableNo, Database::Item);
        FieldMeta.SetRange(FieldName, BrandFieldName);
        if FieldMeta.FindFirst() then begin
            FRef := RRef.Field(FieldMeta."No.");
            exit(Format(FRef.Value));
        end;

        exit('');
    end;
}