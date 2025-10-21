xmlport 50003 "Purchase Price  (Price Lists)" //50003
{
    Caption = 'Purchase Price Import (Price Lists)';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(PriceImport)
        {
            tableelement(PLL; "Price List Line")
            {
                XmlName = 'Integer';
                AutoSave = false; // we validate & insert ourselves

                // Incoming XML elements
                textelement(ItemNo) { MinOccurs = Once; }
                textelement(VendorNo) { MinOccurs = Once; }
                textelement(CurrencyCode) { }
                textelement(StartingDate) { }
                textelement(DirectUnitCost) { }
                textelement(MinimumQuantity) { }
                textelement(UnitofMeasure) { }
                textelement(Brand) { }            // informational only
                textelement(ItemDescription) { }   // informational only

                trigger OnBeforeInsertRecord()
                var
                    D: Date;
                    DecVal: Decimal;
                begin
                    EnsureHeaderExists(PriceListCode); // make sure header is there

                    PLL.Validate("Price List Code", PriceListCode);
                    PLL.Validate("Price Type", PLL."Price Type"::Purchase);
                    PLL.Validate("Source Type", PLL."Source Type"::Vendor);
                    PLL.Validate("Source No.", CopyStr(VendorNo, 1, MaxStrLen(PLL."Source No.")));

                    PLL.Validate("Asset Type", PLL."Asset Type"::Item);
                    PLL.Validate("Asset No.", CopyStr(ItemNo, 1, MaxStrLen(PLL."Asset No.")));

                    if UnitofMeasure <> '' then
                        PLL.Validate("Unit of Measure Code", CopyStr(UnitofMeasure, 1, MaxStrLen(PLL."Unit of Measure Code")));

                    if CurrencyCode <> '' then
                        PLL.Validate("Currency Code", CopyStr(CurrencyCode, 1, MaxStrLen(PLL."Currency Code")));

                    if StartingDate <> '' then begin
                        if not Evaluate(D, StartingDate) then
                            Error('Invalid StartingDate: %1', StartingDate);
                        PLL.Validate("Starting Date", D);
                    end;

                    if MinimumQuantity <> '' then begin
                        if not TryParseDecimal(MinimumQuantity, DecVal) then
                            Error('Invalid MinimumQuantity: %1', MinimumQuantity);
                        PLL.Validate("Minimum Quantity", DecVal);
                    end;

                    if DirectUnitCost <> '' then begin
                        if not TryParseDecimal(DirectUnitCost, DecVal) then
                            Error('Invalid DirectUnitCost: %1', DirectUnitCost);
                        // Amount Type must be Price when setting the amount

                    end;

                    PLL.Insert(true);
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
                group(Options)
                {
                    field(PriceListCode; PriceListCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Price List Code';
                        ToolTip = 'Target Price List to import into. Will be created if it does not exist (Purchase type).';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if PriceListCode = '' then
                PriceListCode := 'EDI-PUR';
        end;
    }

    var
        PriceListCode: Code[20];

    local procedure EnsureHeaderExists(Code: Code[20])
    var
        PLH: Record "Price List Header";
    begin
        if Code = '' then
            Error('Price List Code is required.');

        if not PLH.Get(Code) then begin
            PLH.Init();
            PLH.Validate(Code, Code);
            PLH.Validate("Price Type", PLH."Price Type"::Purchase);
            // Optional: set Currency here if you only want a single-currency header.
            PLH.Insert(true);
        end else begin
            // Ensure it is a Purchase type header
            if PLH."Price Type" <> PLH."Price Type"::Purchase then
                Error('Price List "%1" exists but is not a Purchase type.', Code);
        end;
    end;

    local procedure TryParseDecimal(TextNumber: Text; var OutDec: Decimal): Boolean
    var
        T: Text;
    begin
        if TextNumber = '' then
            exit(false);
        T := DelChr(TextNumber, '=', ' ');
        if Evaluate(OutDec, T) then
            exit(true);
        T := ConvertStr(T, ',', '.');
        exit(Evaluate(OutDec, T));
    end;
}