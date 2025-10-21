xmlport 50010 "Import EDI Sales Order Ded" //50010
{
    Caption = 'Import EDI Sales Order Ded';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    // XML shape:
    // <Root>
    //   <SalesPOHeader>
    //     ... header fields ...
    //     <SalesPOLine>
    //        ... line fields ...
    //        <Allowance-DiscountLine>
    //           <Type>...</Type>
    //           <DisDescription>...</DisDescription>
    //           <Percent>...</Percent>
    //        </Allowance-DiscountLine>
    //     </SalesPOLine>
    //   </SalesPOHeader>
    // </Root>

    schema
    {
        textelement(Root)
        {
            tableelement(SalesHeader; "Sales Header")
            {
                XmlName = 'SalesPOHeader';
                AutoSave = false; // We insert explicitly after mapping

                // --- Header (from your spec) ---
                // Required: External Document No.
                textelement(PONumber) { MinOccurs = Once; } // -> SalesHeader."External Document No."

                // Dates & id/text values
                textelement(PODate) { }
                textelement(VendorNumber) { }
                textelement(VendorName) { }

                // Bill-to / Sell-to
                fieldelement(BilltoCustomerID; SalesHeader."Sell-to Customer No.") { }
                fieldelement(BilltoName; SalesHeader."Bill-to Name") { }
                fieldelement(BilltoAddr; SalesHeader."Bill-to Address") { }
                fieldelement(BilltoCity; SalesHeader."Bill-to City") { }
                fieldelement(BilltoState; SalesHeader."Bill-to County") { }
                fieldelement(BilltoZipCode; SalesHeader."Bill-to Post Code") { }
                fieldelement(BilltoCountry; SalesHeader."Bill-to Country/Region Code") { }

                // Ship-to (code or freeform)
                textelement(ShiptoName) { }
                textelement(ShiptoCode) { }
                textelement(ShiptoAddr) { }
                textelement(ShiptoCity) { }
                textelement(ShiptoState) { }
                textelement(ShiptoZipCode) { }
                textelement(ShiptoCountry) { }

                // More header text
                textelement(ArriveDate) { }  // -> Requested Delivery Date
                textelement(CancelDate) { }  // -> Promised Delivery Date
                textelement(PaymentTerm) { }  // -> Payment Terms Code
                textelement(BuyerNumber) { }
                textelement(BuyerName) { }
                textelement(DepartmentNumber) { }
                textelement(DepartmentName) { }
                textelement(WarehouseNumber) { }  // -> Location Code (optional)

                // --- Lines ---
                tableelement(SalesLine; "Sales Line")
                {
                    XmlName = 'SalesPOLine';
                    AutoSave = false;

                    // Identification
                    textelement(LineItemNumber) { }
                    textelement(PSMTItemNo) { }
                    // Treat VendorItemNo as text (we resolve ourselves)
                    textelement(VendorItemNo) { }
                    textelement(SellUPC) { }

                    // Brand in your spec is FIELD on Sales Line; many tenants don’t have it.
                    // Keep as text to avoid compile issues. If you have a Brand field, map via fieldelement instead.
                    textelement(BrandTxt) { XmlName = 'Brand'; }

                    // Description exists on standard
                    fieldelement(Description; SalesLine.Description) { }

                    // Optional descriptive values
                    textelement(PackSize) { }
                    textelement(NetWeight) { }

                    // Quantity & UOM: your spec shows FIELD, but for robust import we read text then Validate
                    textelement(QuantityTxt) { XmlName = 'Quantity'; }
                    textelement(UOM) { } // Unit of Measure Code

                    // Unit cost (sales side = Unit Price)
                    // Spec marks UnitCost as FIELD Sales Line::Unit Price; we accept text and Validate.
                    textelement(UnitCostTxt) { XmlName = 'UnitCost'; }

                    // ExtendedCost is informational; not validated into BC
                    textelement(ExtendedCostTxt) { XmlName = 'ExtendedCost'; }

                    // ---- Allowance-DiscountLine (nested) ----
                    textelement(AllowanceDiscountLine)
                    {
                        textelement(DiscountType) { XmlName = 'Type'; }
                        textelement(DisDescription) { }
                        textelement(PercentTxt) { XmlName = 'Percent'; } // we’ll map to "Line Discount %"
                    }

                    trigger OnBeforeInsertRecord()
                    var
                        Qty: Decimal;
                        Price: Decimal;
                        DiscPct: Decimal;
                        ItemNoResolved: Code[20];
                    begin
                        // tie line to inserted header
                        SalesLine.Validate("Document Type", SalesHeader."Document Type");
                        SalesLine.Validate("Document No.", SalesHeader."No.");

                        // Resolve item (VendorItemNo > UPC > PSMTItemNo)
                        if VendorItemNo <> '' then
                            ItemNoResolved := CopyStr(VendorItemNo, 1, 20);
                        if (ItemNoResolved = '') and (SellUPC <> '') then
                            ItemNoResolved := ResolveItemFromUPC(SellUPC);
                        if (ItemNoResolved = '') and (PSMTItemNo <> '') then
                            ItemNoResolved := CopyStr(PSMTItemNo, 1, 20);

                        if ItemNoResolved = '' then
                            Error(
                              'Cannot resolve Item for line %1 (VendorItemNo="%2", UPC="%3", PSMTItemNo="%4").',
                              LineItemNumber, VendorItemNo, SellUPC, PSMTItemNo);

                        SalesLine.Validate(Type, SalesLine.Type::Item);
                        SalesLine.Validate("No.", ItemNoResolved);

                        // Optional: keep Brand in Description 2 if you want it visible
                        if BrandTxt <> '' then
                            SalesLine.Validate("Description 2",
                                CopyStr(BrandTxt, 1, MaxStrLen(SalesLine."Description 2")));

                        // Quantity
                        if TryParseDecimal(QuantityTxt, Qty) then
                            SalesLine.Validate(Quantity, Qty);

                        // UOM
                        if UOM <> '' then
                            SalesLine.Validate("Unit of Measure Code",
                                CopyStr(UOM, 1, MaxStrLen(SalesLine."Unit of Measure Code")));

                        // Unit price (UnitCostTxt on import)
                        if TryParseDecimal(UnitCostTxt, Price) then
                            SalesLine.Validate("Unit Price", Price);

                        // Discount percent (text → field)
                        if TryParseDecimal(PercentTxt, DiscPct) then
                            SalesLine.Validate("Line Discount %", DiscPct);

                        SalesLine.Insert(true);
                    end;
                }

                // --- Insert header once content is known ---
                trigger OnBeforeInsertRecord()
                var
                    D: Date;
                begin
                    SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);

                    // External Document No.
                    if PONumber = '' then
                        Error('PONumber (External Document No.) is required.');
                    SalesHeader.Validate("External Document No.",
                        CopyStr(PONumber, 1, MaxStrLen(SalesHeader."External Document No.")));

                    // Dates
                    if TryParseDate(PODate, D) then begin
                        SalesHeader.Validate("Posting Date", D);
                        SalesHeader.Validate("Document Date", D);
                    end;
                    if TryParseDate(ArriveDate, D) then
                        SalesHeader.Validate("Requested Delivery Date", D);
                    if TryParseDate(CancelDate, D) then
                        SalesHeader.Validate("Promised Delivery Date", D);

                    // Payment Terms Code
                    if PaymentTerm <> '' then
                        SalesHeader.Validate("Payment Terms Code",
                            CopyStr(PaymentTerm, 1, MaxStrLen(SalesHeader."Payment Terms Code")));

                    // Location from WarehouseNumber (optional)
                    if WarehouseNumber <> '' then
                        SalesHeader.Validate("Location Code",
                            CopyStr(WarehouseNumber, 1, MaxStrLen(SalesHeader."Location Code")));

                    // Ship-to
                    if ShiptoCode <> '' then
                        SalesHeader.Validate("Ship-to Code",
                            CopyStr(ShiptoCode, 1, MaxStrLen(SalesHeader."Ship-to Code")))
                    else begin
                        if ShiptoName <> '' then
                            SalesHeader.Validate("Ship-to Name",
                                CopyStr(ShiptoName, 1, MaxStrLen(SalesHeader."Ship-to Name")));
                        if ShiptoAddr <> '' then
                            SalesHeader.Validate("Ship-to Address",
                                CopyStr(ShiptoAddr, 1, MaxStrLen(SalesHeader."Ship-to Address")));
                        if ShiptoCity <> '' then
                            SalesHeader.Validate("Ship-to City",
                                CopyStr(ShiptoCity, 1, MaxStrLen(SalesHeader."Ship-to City")));
                        if ShiptoState <> '' then
                            SalesHeader.Validate("Ship-to County",
                                CopyStr(ShiptoState, 1, MaxStrLen(SalesHeader."Ship-to County")));
                        if ShiptoZipCode <> '' then
                            SalesHeader.Validate("Ship-to Post Code",
                                CopyStr(ShiptoZipCode, 1, MaxStrLen(SalesHeader."Ship-to Post Code")));
                        if ShiptoCountry <> '' then
                            SalesHeader.Validate("Ship-to Country/Region Code",
                                CopyStr(ShiptoCountry, 1, MaxStrLen(SalesHeader."Ship-to Country/Region Code")));
                    end;

                    SalesHeader.Insert(true);
                end;
            }
        }
    }

    // (Optional) requestpage not required for stream/file import; omit for simplicity

    // ===== Helpers =====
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
        // fallback for comma decimals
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

        // Fallback: treat as direct item no.
        if Item.Get(CopyStr(UPCValue, 1, MaxStrLen(Item."No."))) then
            exit(Item."No.");

        exit('');
    end;
}