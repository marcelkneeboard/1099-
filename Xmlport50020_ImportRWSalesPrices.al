xmlport 50020 "Import RW Sales Prices"
{
    Caption = 'Import RW Sales Prices';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // Root node per spec: <ItemWeight>
        textelement(ItemWeight)
        {
            // Loop node using Integer table (simple iterator)
            tableelement(Integer; Integer)
            {
                AutoSave = false;

                // Payload nodes inside each <Integer> block
                textelement(ItemNo) { }          // <ItemNo>
                textelement(RWSalesPrice) { }    // <RWSalesPrice>

                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                    RWPriceDec: Decimal;
                begin
                    if ItemNo = '' then
                        exit;

                    if not Item.Get(ItemNo) then
                        Error('Item %1 not found.', ItemNo);

                    RWPriceDec := EvaluateDecimal(RWSalesPrice);

                    // --- Write price using the NEW price lists model ---
                    // (avoids the obsolete "Sales Price" table and removes FieldExist usage)
                    CreateOrUpdatePriceListLine(ItemNo, RWPriceDec);
                end;
            }
        }
    }

    requestpage { }

    // ================= Helpers =================

    local procedure EvaluateDecimal(ValueText: Text): Decimal
    var
        D: Decimal;
    begin
        if not Evaluate(D, ValueText) then
            Error('Invalid decimal value: %1', ValueText);
        exit(D);
    end;

    /// Upserts a Price List Line for All Customers, Asset=Item, for today's date.
    /// Uses Price List Header/Line (new pricing) to avoid obsolete Sales Price table.
    local procedure CreateOrUpdatePriceListLine(ItemNo: Code[20]; UnitPrice: Decimal)
    var
        PLHeader: Record "Price List Header";
        PLLine: Record "Price List Line";
        HeaderCode: Code[20];
        TodayDate: Date;
        NextNo: Integer;
    begin
        HeaderCode := 'RW-ALL';
        TodayDate := Today;

        // Ensure header exists (minimal fields)
        if not PLHeader.Get(HeaderCode) then begin
            PLHeader.Init();
            PLHeader.Validate(Code, HeaderCode);
            PLHeader.Validate(Description, 'RW Import – All Customers');
            // Optionally set Status if present in your version:
            // PLHeader.Validate(Status, PLHeader.Status::Active);
            PLHeader.Insert(true);
        end;

        // Try to find an existing line for this Item/All Customers/Today
        PLLine.Reset();
        PLLine.SetRange("Price List Code", HeaderCode);
        PLLine.SetRange("Source Type", PLLine."Source Type"::"All Customers");
        PLLine.SetRange("Asset Type", PLLine."Asset Type"::Item);
        PLLine.SetRange("Asset No.", ItemNo);
        PLLine.SetRange("Starting Date", TodayDate);
        // Add more filters if you want to scope by UOM/Currency/etc.

        if not PLLine.FindFirst() then begin
            // Create a new line
            PLLine.Init();
            PLLine.Validate("Price List Code", HeaderCode);
            PLLine.Validate("Source Type", PLLine."Source Type"::"All Customers");
            PLLine.Validate("Asset Type", PLLine."Asset Type"::Item);
            PLLine.Validate("Asset No.", ItemNo);
            PLLine.Validate("Starting Date", TodayDate);
            // Amount Type defaults to Price in most envs; set explicitly if needed:
            // PLLine.Validate("Amount Type", PLLine."Amount Type"::Price);
            PLLine.Validate("Unit Price", UnitPrice);

            // Generate Line No.
            NextNo := NextLineNo(HeaderCode);
            PLLine.Validate("Line No.", NextNo);

            PLLine.Insert(true);
        end else begin
            // Update existing line
            PLLine.Validate("Unit Price", UnitPrice);
            PLLine.Modify(true);
        end;
    end;

    local procedure NextLineNo(PriceListCode: Code[20]): Integer
    var
        PLLine: Record "Price List Line";
    begin
        PLLine.Reset();
        PLLine.SetRange("Price List Code", PriceListCode);
        if PLLine.FindLast() then
            exit(PLLine."Line No." + 10000);
        exit(10000);
    end;
}