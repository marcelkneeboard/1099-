xmlport 50027 "Import Sales Order Grupo Ramos"
{
    Caption = 'Import Sales Order Grupo Ramos';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // <Root>
        textelement(Root)
        {
            // <SalesPOHeader> bound to Sales Header (we'll insert Orders)
            tableelement(SalesPOHeader; "Sales Header")
            {
                AutoSave = true; // let the runtime insert after we set fields in OnBeforeInsertRecord

                // === HEADER NODES ===

                // PO Number from partner -> map to External Document No.
                textelement(PONumber) { }                // <PONumber>

                // Dates (text in file) -> we'll parse into Shipment/Promised dates
                textelement(PODate) { }                  // <PODate>
                textelement(ShipDate) { }                // <ShipDate>
                textelement(CancelDate) { }              // <CancelDate>

                // Party info (text) – we'll assume Vendor* mean Customer for this Sales import
                // If these are truly vendor fields, replace mapping as needed.
                textelement(VendorNumber) { }            // <VendorNumber>
                textelement(VendorName) { }              // <VendorName>

                // Bill-to, some map directly to fields
                fieldelement(BilltoName; SalesPOHeader."Bill-to Name") { }
                fieldelement(BilltoAddr; SalesPOHeader."Bill-to Address") { }
                fieldelement(BilltoCity; SalesPOHeader."Bill-to City") { }
                fieldelement(BilltoState; SalesPOHeader."Bill-to County") { }
                fieldelement(BilltoZipCode; SalesPOHeader."Bill-to Post Code") { }

                // Country code comes as text; map to Bill-to Country/Region Code in trigger
                textelement(BilltoCountry) { }           // <Country Code>

                // Totals section (at end of header scope, values provided by file)
                textelement(SalesPOTotals) { }           // <SalesPOTotals>
                textelement(NumberofLines) { }           // <NumberofLines>
                textelement(POTotal) { }                 // <POTotal>

                // === LINES ===
                // <SalesPOLine> … </SalesPOLine>
                tableelement(SalesPOLine; "Sales Line")
                {
                    AutoSave = true;

                    // Link each line to the parent Sales Header record
                    LinkTable = SalesPOHeader;
                    LinkFields = "Document Type" = field("Document Type"),
                                 "Document No." = field("No.");

                    // Provided nodes
                    textelement(LineItemNumber) { }       // <LineItemNumber>
                    textelement(SKU) { }                  // <SKU> (kept as text; use if you need to derive Variant, etc.)
                    fieldelement(VendorItemNo; SalesPOLine."No.") { }   // per spec: map to Sales Line::No.
                    textelement(SellUPC) { }              // <SellUPC> (text)
                    fieldelement(Description; SalesPOLine.Description) { }
                    fieldelement(Quantity; SalesPOLine.Quantity) { }

                    // Use "Unit of Measure Code" (standard field)
                    fieldelement(UOM; SalesPOLine."Unit of Measure Code") { }

                    // Unit cost from file (text). We'll map to Unit Price (sales) unless you prefer otherwise.
                    textelement(UnitCost) { }             // <UnitCost>

                    trigger OnBeforeInsertRecord()
                    var
                        UnitPriceDec: Decimal;
                    begin
                        // Ensure we're creating sales order lines
                        SalesPOLine.Validate("Document Type", SalesPOLine."Document Type"::Order);

                        // Line No. (increment by 10,000)
                        SalesPOLine.Validate("Line No.", NextLineNo(SalesPOLine."Document Type", SalesPOLine."Document No."));

                        // Type -> Item when "No." provided
                        if SalesPOLine."No." <> '' then
                            SalesPOLine.Validate(Type, SalesPOLine.Type::Item);

                        // Map UnitCost (text) -> Unit Price (sales context)
                        if UnitCost <> '' then
                            if Evaluate(UnitPriceDec, UnitCost) then
                                SalesPOLine.Validate("Unit Price", UnitPriceDec);

                        // Optional: use SKU/SellUPC if you need extra logic (e.g., derive item/variant)
                        // (left as-is to match your node spec without enforcing mapping)
                    end;
                }

                // ===== Header: finalize and insert =====
                trigger OnBeforeInsertRecord()
                var
                    PODateD: Date;
                    ShipDateD: Date;
                    CancelDateD: Date;
                begin
                    // Create Sales Order document
                    SalesPOHeader.Validate("Document Type", SalesPOHeader."Document Type"::Order);

                    // External Document No. from <PONumber>
                    if PONumber <> '' then
                        SalesPOHeader.Validate("External Document No.", CopyStr(PONumber, 1, MaxStrLen(SalesPOHeader."External Document No.")));

                    // Assume VendorNumber/Name provided are actually Customer (Grupo Ramos)
                    if VendorNumber <> '' then
                        SalesPOHeader.Validate("Sell-to Customer No.", CopyStr(VendorNumber, 1, MaxStrLen(SalesPOHeader."Sell-to Customer No.")));
                    if VendorName <> '' then
                        SalesPOHeader.Validate("Sell-to Customer Name", CopyStr(VendorName, 1, MaxStrLen(SalesPOHeader."Sell-to Customer Name")));

                    // Country (text) -> Bill-to Country/Region Code
                    if BilltoCountry <> '' then
                        SalesPOHeader.Validate("Bill-to Country/Region Code", CopyStr(BilltoCountry, 1, MaxStrLen(SalesPOHeader."Bill-to Country/Region Code")));

                    // Dates
                    if TryEvalDate(PODate, PODateD) then
                        SalesPOHeader.Validate("Document Date", PODateD);

                    if TryEvalDate(ShipDate, ShipDateD) then
                        SalesPOHeader.Validate("Shipment Date", ShipDateD);

                    if TryEvalDate(CancelDate, CancelDateD) then
                        SalesPOHeader.Validate("Promised Delivery Date", CancelDateD);
                end;
            }
        }
    }

    requestpage { }

    // ===== Helpers =====

    local procedure TryEvalDate(Txt: Text; var D: Date): Boolean
    begin
        if Txt = '' then
            exit(false);
        if Evaluate(D, Txt) then
            exit(true);
        // Try common formats if needed (e.g., yyyymmdd)
        if StrLen(Txt) = 8 then begin
            // naive yyyymmdd
            if Evaluate(D, FormatDateYMD(Txt)) then
                exit(true);
        end;
        exit(false);
    end;

    local procedure FormatDateYMD(Ymd: Text): Text
    var
        Y: Text;
        M: Text;
        Da: Text;
    begin
        Y := CopyStr(Ymd, 1, 4);
        M := CopyStr(Ymd, 5, 2);
        Da := CopyStr(Ymd, 7, 2);
        exit(StrSubstNo('%1-%2-%3', Y, M, Da)); // ISO yyyy-mm-dd
    end;

    local procedure NextLineNo(DocType: Enum "Sales Document Type"; DocNo: Code[20]): Integer
    var
        SL: Record "Sales Line";
    begin
        SL.Reset();
        SL.SetRange("Document Type", DocType);
        SL.SetRange("Document No.", DocNo);
        if SL.FindLast() then
            exit(SL."Line No." + 10000);
        exit(10000);
    end;
}