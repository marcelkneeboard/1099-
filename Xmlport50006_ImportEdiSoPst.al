xmlport 50006 "Import EDI Sales Order PST" //50006
{
    Caption = 'Import EDI Sales Order PST';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true; // set false if your XML has no namespaces

    // XML structure:
    // <Root>
    //   <SalesPOHeader>
    //     <PONumber>...</PONumber>
    //     <PODate>...</PODate>
    //     ...
    //     <SalesPOLine>
    //       <LineItemNumber>...</LineItemNumber>
    //       <PSMTItemNo>...</PSMTItemNo>
    //       <VendorItemNo>...</VendorItemNo>
    //       <SellUPC>...</SellUPC>
    //       <Description>...</Description>
    //       <Quantity>...</Quantity>
    //       <UOM>...</UOM>
    //       <UnitCost>...</UnitCost>
    //       <ExtendedCost>...</ExtendedCost>
    //     </SalesPOLine>
    //     <SalesPOTotals>...</SalesPOTotals>
    //   </SalesPOHeader>
    // </Root>

    schema
    {
        textelement(Root)
        {
            tableelement(SalesHeader; "Sales Header")
            {
                XmlName = 'SalesPOHeader';
                AutoSave = false; // insert explicitly after validations

                // ----- Header elements (text) -----
                textelement(PONumber) { MinOccurs = Once; }   // -> External Document No. (required)
                textelement(PODate) { }                       // -> Posting/Document Date
                textelement(VendorNumber) { }                 // informational
                textelement(VendorName) { }                   // informational

                // Bill-to (write directly to Sales Header fields)
                textelement(BilltoName) { }
                textelement(BilltoAddr) { }
                textelement(BilltoCity) { }
                textelement(BilltoState) { }                  // -> Bill-to County
                textelement(BilltoZipCode) { }
                textelement(BilltoCountry) { }                // -> Bill-to Country/Region Code

                // Ship-to (text inputs)
                textelement(ShiptoName) { }
                textelement(ShiptoCode) { }                   // if provided, we’ll set Ship-to Code; else write address fields
                textelement(ShiptoAddr) { }
                textelement(ShiptoCity) { }
                textelement(ShiptoState) { }                  // -> Ship-to County
                textelement(ShiptoZipCode) { }
                textelement(ShiptoCountry) { }                // -> Ship-to Country/Region Code

                // Dates & others
                textelement(ArriveDate) { }                   // -> Requested Delivery Date
                textelement(CancelDate) { }                   // -> Promised Delivery Date (approx)
                textelement(PaymentTerm) { }                  // -> Payment Terms Code
                textelement(BuyerNumber) { }                  // informational
                textelement(BuyerName) { }                    // informational
                textelement(DepartmentNumber) { }             // informational
                textelement(DepartmentName) { }               // informational
                textelement(WarehouseNumber) { }              // -> Location Code (if you want; optional)

                // ----- Lines -----
                tableelement(SalesLine; "Sales Line")
                {
                    XmlName = 'SalesPOLine';
                    AutoSave = false;

                    textelement(LineItemNumber) { }
                    textelement(PSMTItemNo) { }       // fallback item key
                    textelement(VendorItemNoTxt) { }  // preferred -> Sales Line "No."
                    textelement(SellUPC) { }          // try to resolve via Item Reference (Bar Code)
                    textelement(DescriptionTxt) { }
                    textelement(QuantityTxt) { }
                    textelement(UOM) { }
                    textelement(UnitCostTxt) { }      // -> Sales Line "Unit Price"
                    textelement(ExtendedCostTxt) { }  // informational (system calculates amounts)

                    trigger OnBeforeInsertRecord()
                    var
                        Qty: Decimal;
                        UnitPrice: Decimal;
                        ItemNoResolved: Code[20];
                    begin
                        // Link line to just-inserted header
                        SalesLine.Validate("Document Type", SalesHeader."Document Type");
                        SalesLine.Validate("Document No.", SalesHeader."No.");

                        // Resolve Item:
                        // 1) Use explicit VendorItemNo (maps directly to "No.")
                        if VendorItemNoTxt <> '' then
                            ItemNoResolved := CopyStr(VendorItemNoTxt, 1, 20);

                        // 2) Else try SellUPC via Item Reference (Bar Code)
                        if (ItemNoResolved = '') and (SellUPC <> '') then
                            ItemNoResolved := ResolveItemFromUPC(SellUPC);

                        // 3) Else fallback to PSMTItemNo (treat as item no.)
                        if (ItemNoResolved = '') and (PSMTItemNo <> '') then
                            ItemNoResolved := CopyStr(PSMTItemNo, 1, 20);

                        if ItemNoResolved = '' then
                            Error('Cannot resolve Item for line %1 (VendorItemNo="%2", UPC="%3", PSMTItemNo="%4").',
                                  LineItemNumber, VendorItemNoTxt, SellUPC, PSMTItemNo);

                        SalesLine.Validate(Type, SalesLine.Type::Item);
                        SalesLine.Validate("No.", ItemNoResolved);

                        if DescriptionTxt <> '' then
                            SalesLine.Validate(Description, CopyStr(DescriptionTxt, 1, MaxStrLen(SalesLine.Description)));

                        if TryParseDecimal(QuantityTxt, Qty) then
                            SalesLine.Validate(Quantity, Qty);

                        if UOM <> '' then
                            SalesLine.Validate("Unit of Measure Code", CopyStr(UOM, 1, MaxStrLen(SalesLine."Unit of Measure Code")));

                        if TryParseDecimal(UnitCostTxt, UnitPrice) then
                            SalesLine.Validate("Unit Price", UnitPrice); // Sales line uses Unit Price (excl. VAT)

                        // ExtendedCostTxt is informational; BC derives amounts from price/qty/VAT Posting

                        SalesLine.Insert(true);
                    end;
                }

                // Totals (present in XML; not stored)
                textelement(SalesPOTotals) { }
                textelement(NumberofLines) { }
                textelement(NumberofItems) { }
                textelement(POTotal) { }

                // ----- Insert Header -----
                trigger OnBeforeInsertRecord()
                var
                    D: Date;
                begin
                    // Create Sales Order header
                    SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);

                    // External Document No. from PONumber (required)
                    if PONumber = '' then
                        Error('PONumber (External Document No.) is required.');
                    SalesHeader.Validate("External Document No.", CopyStr(PONumber, 1, MaxStrLen(SalesHeader."External Document No.")));

                    // Dates
                    if TryParseDate(PODate, D) then begin
                        SalesHeader.Validate("Posting Date", D);
                        SalesHeader.Validate("Document Date", D);
                    end;
                    if TryParseDate(ArriveDate, D) then
                        SalesHeader.Validate("Requested Delivery Date", D);
                    if TryParseDate(CancelDate, D) then
                        SalesHeader.Validate("Promised Delivery Date", D);

                    // Payment Term -> Payment Terms Code (if provided)
                    if PaymentTerm <> '' then
                        SalesHeader.Validate("Payment Terms Code",
                          CopyStr(PaymentTerm, 1, MaxStrLen(SalesHeader."Payment Terms Code")));

                    // Optional: WarehouseNumber -> Location Code
                    if WarehouseNumber <> '' then
                        SalesHeader.Validate("Location Code",
                          CopyStr(WarehouseNumber, 1, MaxStrLen(SalesHeader."Location Code")));

                    // Bill-to (freeform)
                    if BilltoName <> '' then
                        SalesHeader.Validate("Bill-to Name", CopyStr(BilltoName, 1, MaxStrLen(SalesHeader."Bill-to Name")));
                    if BilltoAddr <> '' then
                        SalesHeader.Validate("Bill-to Address", CopyStr(BilltoAddr, 1, MaxStrLen(SalesHeader."Bill-to Address")));
                    if BilltoCity <> '' then
                        SalesHeader.Validate("Bill-to City", CopyStr(BilltoCity, 1, MaxStrLen(SalesHeader."Bill-to City")));
                    if BilltoState <> '' then
                        SalesHeader.Validate("Bill-to County", CopyStr(BilltoState, 1, MaxStrLen(SalesHeader."Bill-to County")));
                    if BilltoZipCode <> '' then
                        SalesHeader.Validate("Bill-to Post Code", CopyStr(BilltoZipCode, 1, MaxStrLen(SalesHeader."Bill-to Post Code")));
                    if BilltoCountry <> '' then
                        SalesHeader.Validate("Bill-to Country/Region Code",
                          CopyStr(BilltoCountry, 1, MaxStrLen(SalesHeader."Bill-to Country/Region Code")));

                    // Ship-to:
                    if ShiptoCode <> '' then
                        // If Ship-to Code is provided, use it (pulls address from customer Ship-to)
                        SalesHeader.Validate("Ship-to Code", CopyStr(ShiptoCode, 1, MaxStrLen(SalesHeader."Ship-to Code")))
                    else begin
                        // Otherwise write the freeform ship-to address
                        if ShiptoName <> '' then
                            SalesHeader.Validate("Ship-to Name", CopyStr(ShiptoName, 1, MaxStrLen(SalesHeader."Ship-to Name")));
                        if ShiptoAddr <> '' then
                            SalesHeader.Validate("Ship-to Address", CopyStr(ShiptoAddr, 1, MaxStrLen(SalesHeader."Ship-to Address")));
                        if ShiptoCity <> '' then
                            SalesHeader.Validate("Ship-to City", CopyStr(ShiptoCity, 1, MaxStrLen(SalesHeader."Ship-to City")));
                        if ShiptoState <> '' then
                            SalesHeader.Validate("Ship-to County", CopyStr(ShiptoState, 1, MaxStrLen(SalesHeader."Ship-to County")));
                        if ShiptoZipCode <> '' then
                            SalesHeader.Validate("Ship-to Post Code", CopyStr(ShiptoZipCode, 1, MaxStrLen(SalesHeader."Ship-to Post Code")));
                        if ShiptoCountry <> '' then
                            SalesHeader.Validate("Ship-to Country/Region Code",
                              CopyStr(ShiptoCountry, 1, MaxStrLen(SalesHeader."Ship-to Country/Region Code")));
                    end;

                    // NOTE: This xmlport does NOT set the Sell-to Customer No.
                    // If your EDI maps a specific customer, add logic here to set "Sell-to Customer No." (or use a default).
                    // Example:
                    // SalesHeader.Validate("Sell-to Customer No.", 'C00010');

                    SalesHeader.Insert(true);
                end;
            }
        }
    }

    // ----- Helpers -----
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