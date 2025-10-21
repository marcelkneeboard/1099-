xmlport 50019 "Import EDI Sales Order NW" //50019
{
    Caption = 'Import EDI Sales Order NW';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Root
        textelement(Root)
        {
            // Sales Order Header
            tableelement(SalesPOHeader; "Sales Header")
            {
                XmlName = 'SalesPOHeader';
                AutoSave = false; // we control when to insert/update
                // We'll always create Orders
                SourceTableView = where("Document Type" = const(Order));

                // ---- Header fields from XML (mix of real fields and textelements) ----
                fieldelement(PONumber; SalesPOHeader."External Document No.") { XmlName = 'PONumber'; }

                // Free-text nodes captured to variables then applied on insert
                textelement(PODate) { }
                textelement(VendorNumber) { } // optional; not used for sales order logic
                textelement(BilltoName) { }
                textelement(BilltoAddr) { }
                textelement(BilltoCity) { }
                textelement(BilltoState) { }
                textelement(BilltoZipCode) { }
                textelement(BilltoCountry) { }
                textelement(ShiptoName) { }
                textelement(ShiptoCode) { }
                textelement(ShiptoAddr) { }
                textelement(ShiptoCity) { }
                textelement(ShiptoState) { }
                textelement(ShiptoZipCode) { }
                textelement(ShiptoCountry) { }
                textelement(ShipDate) { }
                textelement(CancelDate) { }
                textelement(PaymentTerm) { }

                // ---- Sales Lines ----
                tableelement(SalesPOLine; "Sales Line")
                {
                    XmlName = 'SalesPOLine';
                    AutoSave = false;
                    LinkTable = SalesPOHeader;
                    LinkFields = "Document Type" = FIELD("Document Type"),
                                 "Document No." = FIELD("No.");

                    // Incoming line data (mostly text)
                    textelement(LineItemNumber) { }
                    textelement(SKU) { }
                    textelement(VendorItemNo) { }
                    textelement(SellUPC) { }
                    fieldelement(Description; SalesPOLine.Description) { }
                    fieldelement(Quantity; SalesPOLine.Quantity) { }
                    textelement(UOM) { }
                    textelement(UnitCost) { }

                    // Allowance / Discount sub-block
                    textelement("Allowance-DiscountLine")
                    {
                        // Child nodes captured for future logic
                        textelement(Type) { XmlName = 'Type'; }
                        textelement(DisDescription) { XmlName = 'Description'; }
                        textelement(AllowanceTotal) { XmlName = 'Total'; }
                    }

                    // Totals block (line-level)
                    textelement(SalesPOTotals)
                    {
                        textelement(NumberofLines) { }
                    }

                    trigger OnBeforeInsertRecord()
                    var
                        ItemRef: Record "Item Reference";
                        ItemFound: Boolean;
                        ParsedUnitPrice: Decimal;
                    begin
                        // Ensure doc link is set
                        SalesPOLine.Validate("Document Type", SalesPOHeader."Document Type");
                        SalesPOLine.Validate("Document No.", SalesPOHeader."No.");
                        SalesPOLine.Type := SalesPOLine.Type::Item;

                        // Resolve Item No.: prefer SKU, then VendorItemNo, then SellUPC via item references
                        ItemFound := false;
                        if SKU <> '' then begin
                            SalesPOLine.Validate("No.", SKU);
                            ItemFound := SalesPOLine."No." <> '';
                        end;

                        if (not ItemFound) and (VendorItemNo <> '') then begin
                            // Try vendor item as Item Reference of type Vendor
                            ItemRef.Reset();
                            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::Vendor);
                            ItemRef.SetRange("Reference No.", VendorItemNo);
                            if ItemRef.FindFirst() then begin
                                SalesPOLine.Validate("No.", ItemRef."Item No.");
                                ItemFound := true;
                            end;
                        end;

                        if (not ItemFound) and (SellUPC <> '') then begin
                            ItemRef.Reset();
                            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
                            ItemRef.SetRange("Reference No.", SellUPC);
                            if ItemRef.FindFirst() then begin
                                SalesPOLine.Validate("No.", ItemRef."Item No.");
                                ItemFound := true;
                            end;
                        end;

                        // If still not found and SKU looked like an item, keep it — will error at insert if invalid.
                        if not ItemFound then
                            if SKU <> '' then
                                SalesPOLine.Validate("No.", SKU);

                        // UOM (falls back to label name if code not supplied)
                        if UOM <> '' then
                            SalesPOLine.Validate("Unit of Measure Code", CopyStr(UOM, 1, 10));

                        // UnitCost → we treat as Unit Price (sales price) unless you tell me otherwise
                        if TryParseDecimal(UnitCost, ParsedUnitPrice) then
                            SalesPOLine.Validate("Unit Price", ParsedUnitPrice);

                        // Optional: apply allowance/discount (no math by default)
                        // You can parse AllowanceTotal and translate into Line Discount % here if needed.

                        SalesPOLine.Insert(true);
                    end;
                }

                trigger OnBeforeInsertRecord()
                var
                    Cust: Record Customer;
                    PT: Record "Payment Terms";
                begin
                    // Prepare to create a new Sales Order
                    SalesPOHeader.Init();
                    SalesPOHeader.Validate("Document Type", SalesPOHeader."Document Type"::Order);

                    // Customer: use request page default
                    if DefaultCustomerNo = '' then
                        Error('Default Customer No. is required to import the Sales Order.');

                    if not Cust.Get(DefaultCustomerNo) then
                        Error('Customer %1 not found.', DefaultCustomerNo);

                    SalesPOHeader.Validate("Sell-to Customer No.", Cust."No.");

                    // Header fields from XML
                    if PODate <> '' then
                        SalesPOHeader.Validate("Document Date", ParseDateSafe(PODate));

                    if ShipDate <> '' then
                        SalesPOHeader.Validate("Shipment Date", ParseDateSafe(ShipDate));

                    if CancelDate <> '' then
                        SalesPOHeader.Validate("Promised Delivery Date", ParseDateSafe(CancelDate));

                    // Bill-to info (optional text mapping)
                    if BilltoName <> '' then SalesPOHeader."Bill-to Name" := CopyStr(BilltoName, 1, MaxStrLen(SalesPOHeader."Bill-to Name"));
                    if BilltoAddr <> '' then SalesPOHeader."Bill-to Address" := CopyStr(BilltoAddr, 1, MaxStrLen(SalesPOHeader."Bill-to Address"));
                    if BilltoCity <> '' then SalesPOHeader."Bill-to City" := CopyStr(BilltoCity, 1, MaxStrLen(SalesPOHeader."Bill-to City"));
                    if BilltoState <> '' then SalesPOHeader."Bill-to County" := CopyStr(BilltoState, 1, MaxStrLen(SalesPOHeader."Bill-to County"));
                    if BilltoZipCode <> '' then SalesPOHeader."Bill-to Post Code" := CopyStr(BilltoZipCode, 1, MaxStrLen(SalesPOHeader."Bill-to Post Code"));
                    if BilltoCountry <> '' then SalesPOHeader."Bill-to Country/Region Code" := CopyStr(BilltoCountry, 1, 10);

                    // Ship-to info
                    if ShiptoName <> '' then SalesPOHeader."Ship-to Name" := CopyStr(ShiptoName, 1, MaxStrLen(SalesPOHeader."Ship-to Name"));
                    if ShiptoCode <> '' then SalesPOHeader."Ship-to Code" := CopyStr(ShiptoCode, 1, MaxStrLen(SalesPOHeader."Ship-to Code"));
                    if ShiptoAddr <> '' then SalesPOHeader."Ship-to Address" := CopyStr(ShiptoAddr, 1, MaxStrLen(SalesPOHeader."Ship-to Address"));
                    if ShiptoCity <> '' then SalesPOHeader."Ship-to City" := CopyStr(ShiptoCity, 1, MaxStrLen(SalesPOHeader."Ship-to City"));
                    if ShiptoState <> '' then SalesPOHeader."Ship-to County" := CopyStr(ShiptoState, 1, MaxStrLen(SalesPOHeader."Ship-to County"));
                    if ShiptoZipCode <> '' then SalesPOHeader."Ship-to Post Code" := CopyStr(ShiptoZipCode, 1, MaxStrLen(SalesPOHeader."Ship-to Post Code"));
                    if ShiptoCountry <> '' then SalesPOHeader."Ship-to Country/Region Code" := CopyStr(ShiptoCountry, 1, 10);

                    // Payment Terms (try direct code)
                    if PaymentTerm <> '' then
                        if PT.Get(CopyStr(PaymentTerm, 1, 10)) then
                            SalesPOHeader.Validate("Payment Terms Code", PT.Code);

                    // Default Location (optional from request page)
                    if DefaultLocation <> '' then
                        SalesPOHeader.Validate("Location Code", DefaultLocation);

                    SalesPOHeader.Insert(true);
                end;

                trigger OnAfterInsertRecord()
                begin
                    // Optionally post automatically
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
                group(Filters)
                {
                    field(POFilter; POFilter) { ApplicationArea = All; Caption = 'PO No. (External Doc.) filter'; }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        // Optional: limit which incoming POs are accepted (by PONumber) if desired
        if POFilter <> '' then
            ; // keep for future logic (in import we typically cannot pre-filter XML)
    end;

    var
        // Request parameters
        DefaultCustomerNo: Code[20];
        DefaultLocation: Code[10];
        AutoPost: Boolean;
        POFilter: Code[50];

    // ================= Helpers =================

    local procedure ParseDateSafe(DateTxt: Text): Date
    var
        D: Date;
    begin
        // Tries several common EDI formats: YYYYMMDD, YYYY-MM-DD, MM/DD/YYYY
        if DateTxt = '' then
            exit(0D);

        if StrLen(DateTxt) = 8 then begin
            // Assume YYYYMMDD
            if Evaluate(D, CopyStr(DateTxt, 1, 4) + '-' + CopyStr(DateTxt, 5, 2) + '-' + CopyStr(DateTxt, 7, 2)) then
                exit(D);
        end;

        if Evaluate(D, DateTxt) then
            exit(D);

        // Try MM/DD/YYYY → DD/MM/YYYY ambiguity is possible; adapt if needed
        if (StrLen(DateTxt) = 10) and (CopyStr(DateTxt, 3, 1) = '/') then
            if Evaluate(D, CopyStr(DateTxt, 7, 4) + '-' + CopyStr(DateTxt, 1, 2) + '-' + CopyStr(DateTxt, 4, 2)) then
                exit(D);

        // Fallback: zero date
        exit(0D);
    end;

    local procedure TryParseDecimal(Txt: Text; var Value: Decimal): Boolean
    begin
        exit(Evaluate(Value, Txt));
    end;

    local procedure PostOrder(var H: Record "Sales Header")
    var
        PostCU: Codeunit "Sales-Post";
    begin
        H.TestField("No.");
        PostCU.Run(H);
    end;
}