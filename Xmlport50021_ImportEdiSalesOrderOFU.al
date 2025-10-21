xmlport 50021 "Import EDI Sales Order OFU" //50021
{
    Caption = 'Import EDI Sales Order OFU';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // <Root>
        textelement(Root)
        {
            // Header -> Sales Header (we create Orders)
            tableelement(SalesPOHeader; "Sales Header")
            {
                XmlName = 'SalesPOHeader';
                AutoSave = false;
                SourceTableView = where("Document Type" = const(Order));

                // Nodes per spec
                fieldelement(PONumber; SalesPOHeader."External Document No.") { XmlName = 'PONumber'; }

                textelement(PODate) { }
                textelement(BillToName) { XmlName = 'BilltoName'; } // incoming tag is BilltoName
                textelement(ShiptoName) { }
                textelement(ShiptoCode) { }
                textelement(ArriveDate) { }
                textelement(CancelDate) { }

                // Lines
                tableelement(SalesPOLine; "Sales Line")
                {
                    XmlName = 'SalesPOLine';
                    AutoSave = false;
                    LinkTable = SalesPOHeader;
                    LinkFields = "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("No.");

                    // Incoming line nodes
                    textelement(LineItemNumber) { }
                    textelement(VendItemNo) { XmlName = 'VendorItemNo'; }
                    textelement(SellUPC) { }
                    textelement(DescriptionTxt) { XmlName = 'Description'; }
                    textelement(QtyTxt) { XmlName = 'Quantity'; }
                    textelement(UOMTxt) { XmlName = 'UOM'; }
                    textelement(UnitCostTxt) { XmlName = 'UnitCost'; }

                    // Totals block (line section)
                    textelement(SalesPOTotals)
                    {
                        textelement(NumberofLines) { }
                    }

                    trigger OnBeforeInsertRecord()
                    var
                        ItemRef: Record "Item Reference";
                        QtyDec: Decimal;
                        UnitPriceDec: Decimal;
                        ItemResolved: Boolean;
                    begin
                        // Tie the line to the header
                        SalesPOLine.Validate("Document Type", SalesPOHeader."Document Type");
                        SalesPOLine.Validate("Document No.", SalesPOHeader."No.");
                        SalesPOLine.Type := SalesPOLine.Type::Item;

                        // Resolve Item: Vendor reference first, then UPC barcode
                        ItemResolved := false;

                        if VendItemNo <> '' then begin
                            ItemRef.Reset();
                            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::Vendor);
                            ItemRef.SetRange("Reference No.", VendItemNo);
                            if ItemRef.FindFirst() then begin
                                SalesPOLine.Validate("No.", ItemRef."Item No.");
                                ItemResolved := true;
                            end;
                        end;

                        if (not ItemResolved) and (SellUPC <> '') then begin
                            ItemRef.Reset();
                            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
                            ItemRef.SetRange("Reference No.", SellUPC);
                            if ItemRef.FindFirst() then begin
                                SalesPOLine.Validate("No.", ItemRef."Item No.");
                                ItemResolved := true;
                            end;
                        end;

                        // If neither resolved but VendItemNo is actually the real Item No., try it directly
                        if (not ItemResolved) and (VendItemNo <> '') then
                            SalesPOLine.Validate("No.", VendItemNo);

                        // Description (incoming text)
                        if DescriptionTxt <> '' then
                            SalesPOLine.Validate(Description, CopyStr(DescriptionTxt, 1, MaxStrLen(SalesPOLine.Description)));

                        // Quantity
                        if TryParseDecimal(QtyTxt, QtyDec) then
                            SalesPOLine.Validate(Quantity, QtyDec);

                        // UOM
                        if UOMTxt <> '' then
                            SalesPOLine.Validate("Unit of Measure Code", CopyStr(UOMTxt, 1, 10));

                        // Unit cost in the feed → treat as Unit Price on the sales line
                        if TryParseDecimal(UnitCostTxt, UnitPriceDec) then
                            SalesPOLine.Validate("Unit Price", UnitPriceDec);

                        SalesPOLine.Insert(true);
                    end;
                }

                // Create the Sales Order header
                trigger OnBeforeInsertRecord()
                var
                    Cust: Record Customer;
                begin
                    SalesPOHeader.Init();
                    SalesPOHeader.Validate("Document Type", SalesPOHeader."Document Type"::Order);

                    // Customer: either from request page default or error
                    if DefaultCustomerNo = '' then
                        Error('Default Customer No. is required.');

                    if not Cust.Get(DefaultCustomerNo) then
                        Error('Customer %1 not found.', DefaultCustomerNo);

                    SalesPOHeader.Validate("Sell-to Customer No.", Cust."No.");

                    // Dates
                    if PODate <> '' then
                        SalesPOHeader.Validate("Document Date", ParseDateSafe(PODate));
                    if ArriveDate <> '' then
                        SalesPOHeader.Validate("Shipment Date", ParseDateSafe(ArriveDate));
                    if CancelDate <> '' then
                        SalesPOHeader.Validate("Promised Delivery Date", ParseDateSafe(CancelDate));

                    // Bill-to / Ship-to
                    if BillToName <> '' then
                        SalesPOHeader."Bill-to Name" := CopyStr(BillToName, 1, MaxStrLen(SalesPOHeader."Bill-to Name"));
                    if ShiptoName <> '' then
                        SalesPOHeader."Ship-to Name" := CopyStr(ShiptoName, 1, MaxStrLen(SalesPOHeader."Ship-to Name"));
                    if ShiptoCode <> '' then
                        SalesPOHeader."Ship-to Code" := CopyStr(ShiptoCode, 1, MaxStrLen(SalesPOHeader."Ship-to Code"));

                    // External Doc. No. (already bound as PONumber); ensure not blank
                    SalesPOHeader.TestField("External Document No.");

                    // Default Location
                    if DefaultLocation <> '' then
                        SalesPOHeader.Validate("Location Code", DefaultLocation);

                    SalesPOHeader.Insert(true);
                end;

                trigger OnAfterInsertRecord()
                begin
                    if AutoPost then
                        PostOrder(SalesPOHeader);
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
                    field(DefaultCustomerNo; DefaultCustomerNo) { ApplicationArea = All; Caption = 'Default Customer No.'; }
                    field(DefaultLocation; DefaultLocation) { ApplicationArea = All; Caption = 'Default Location Code'; }
                    field(AutoPost; AutoPost) { ApplicationArea = All; Caption = 'Post after import'; }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        // Nothing to pre-filter on import; left for future use.
    end;

    var
        DefaultCustomerNo: Code[20];
        DefaultLocation: Code[10];
        AutoPost: Boolean;

    // ===== Helpers =====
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

        // Natural parse (YYYY-MM-DD, etc.)
        if Evaluate(D, DateTxt) then
            exit(D);

        // MM/DD/YYYY
        if (StrLen(DateTxt) = 10) and (CopyStr(DateTxt, 3, 1) = '/') then
            if Evaluate(D, CopyStr(DateTxt, 7, 4) + '-' + CopyStr(DateTxt, 1, 2) + '-' + CopyStr(DateTxt, 4, 2)) then
                exit(D);

        exit(0D);
    end;

    local procedure PostOrder(var H: Record "Sales Header")
    var
        PostCU: Codeunit "Sales-Post";
    begin
        H.TestField("No.");
        PostCU.Run(H);
    end;
}