xmlport 50002 "Import EDI Sales Order ALC" //50002
{
    Caption = 'Import EDI Sales Order ALC';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;
    DefaultNamespace = 'urn:edi:alc';

    schema
    {
        textelement(Root)
        {
            tableelement(SalesHeader; "Sales Header")
            {
                XmlName = 'SalesPOHeader';
                AutoSave = false;

                // Header inputs (text in the XML)
                textelement(PONumber) { MinOccurs = Once; }
                textelement(PODate) { }
                textelement(VendorNumber) { }
                textelement(VendorName) { }
                textelement(BilltoCustomerID) { }
                textelement(BilltoName) { }
                textelement(ShiptoName) { }
                textelement(ShiptoCode) { }
                textelement(ArriveDate) { }

                tableelement(SalesLine; "Sales Line")
                {
                    XmlName = 'SalesPOLine';
                    AutoSave = false;

                    textelement(LineItemNumber) { }
                    textelement(SellUPC) { }
                    textelement(QuantityTxt) { }
                    textelement(UnitCostTxt) { }   // maps to Sales Line "Unit Price"
                    textelement(TaxPercent) { }
                    textelement(TaxAmount) { }
                    textelement(ExtendedCost) { }

                    trigger OnBeforeInsertRecord()
                    var
                        Qty: Decimal;
                        UnitPrice: Decimal;
                        FoundItemNo: Code[20];
                    begin
                        // Link to header
                        SalesLine.Validate("Document Type", SalesHeader."Document Type");
                        SalesLine.Validate("Document No.", SalesHeader."No.");

                        // Resolve item from UPC or Item No.
                        FoundItemNo := ResolveItemFromUPC(SellUPC);
                        if FoundItemNo = '' then
                            Error('Cannot resolve Item from UPC/No. "%1".', SellUPC);

                        SalesLine.Validate(Type, SalesLine.Type::Item);
                        SalesLine.Validate("No.", FoundItemNo);

                        if TryParseDecimal(QuantityTxt, Qty) then
                            SalesLine.Validate(Quantity, Qty);

                        if TryParseDecimal(UnitCostTxt, UnitPrice) then
                            SalesLine.Validate("Unit Price", UnitPrice); // Sales uses Unit Price

                        SalesLine.Insert(true);
                    end;
                }

                // Totals section (optional; not written to tables)
                textelement(SalesPOTotals) { }
                textelement(NumberofLines) { }
                textelement(POTotal) { }
                textelement(TaxTotal) { }

                trigger OnBeforeInsertRecord()
                var
                    D: Date;
                begin
                    SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);

                    if BilltoCustomerID = '' then
                        Error('Bill-to Customer ID is required.');
                    SalesHeader.Validate("Sell-to Customer No.", CopyStr(BilltoCustomerID, 1, MaxStrLen(SalesHeader."Sell-to Customer No.")));

                    if PONumber = '' then
                        Error('PONumber is required.');
                    SalesHeader.Validate("External Document No.", CopyStr(PONumber, 1, MaxStrLen(SalesHeader."External Document No.")));

                    if TryParseDate(PODate, D) then begin
                        SalesHeader.Validate("Posting Date", D);
                        SalesHeader.Validate("Document Date", D);
                    end;

                    if TryParseDate(ArriveDate, D) then
                        SalesHeader.Validate("Requested Delivery Date", D);

                    if ShiptoCode <> '' then
                        SalesHeader.Validate("Ship-to Code", CopyStr(ShiptoCode, 1, MaxStrLen(SalesHeader."Ship-to Code")))
                    else
                        if ShiptoName <> '' then
                            SalesHeader.Validate("Ship-to Name", CopyStr(ShiptoName, 1, MaxStrLen(SalesHeader."Ship-to Name")));

                    SalesHeader.Insert(true);
                end;
            }
        }
    }

    // Request page (optional fallback customer, if you later add that logic)
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field(DefaultCustomerNo; DefaultCustomerNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Fallback Customer No.';
                        ToolTip = 'Optional: set if you plan to allow import without Bill-to Customer ID.';
                    }
                }
            }
        }
    }

    var
        DefaultCustomerNo: Code[20];

    // ------- Helpers -------
    local procedure TryParseDate(TextDate: Text; var OutDate: Date): Boolean
    begin
        if TextDate = '' then
            exit(false);
        exit(Evaluate(OutDate, TextDate));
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

    local procedure ResolveItemFromUPC(UPCValue: Text): Code[20]
    var
        ItemRef: Record "Item Reference";
        Item: Record Item;
    begin
        if UPCValue = '' then
            exit('');

        // Prefer Item Reference by Bar Code
        ItemRef.Reset();
        ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
        ItemRef.SetRange("Reference No.", CopyStr(UPCValue, 1, MaxStrLen(ItemRef."Reference No.")));
        if ItemRef.FindFirst() then
            exit(ItemRef."Item No.");

        // Fallback to direct Item No.
        if Item.Get(CopyStr(UPCValue, 1, MaxStrLen(Item."No."))) then
            exit(Item."No.");

        exit('');
    end;
}