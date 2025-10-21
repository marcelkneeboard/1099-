xmlport 50012 "Export EDI Purchase Order-1"
{
    Caption = 'Export EDI Purchase Order-1';
    Direction = Export;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = true;

    schema
    {
        // <Root>
        textelement(Root)
        {
            // <PurchaseHeader> … </PurchaseHeader>
            tableelement(PurchaseHeader; "Purchase Header")
            {
                // Only export Purchase Orders
                SourceTableView = where("Document Type" = const(Order));

                // --- Header fields ---
                fieldelement(PurchaseOrderNum; PurchaseHeader."No.") { }
                fieldelement(PurchaserOrderDate; PurchaseHeader."Document Date") { }
                fieldelement(BuyFromVendorID; PurchaseHeader."Buy-from Vendor No.") { }
                fieldelement(BuyFromVendorName; PurchaseHeader."Buy-from Vendor Name") { }
                fieldelement(BuyFromAddress; PurchaseHeader."Buy-from Address") { }
                fieldelement(BuyFromAddress2; PurchaseHeader."Buy-from Address 2") { }
                fieldelement(BuyFromCity; PurchaseHeader."Buy-from City") { }
                fieldelement(BuyFromState; PurchaseHeader."Buy-from County") { }
                fieldelement(BuyFromPostCode; PurchaseHeader."Buy-from Post Code") { }
                fieldelement(BuyFromCountry; PurchaseHeader."Buy-from Country/Region Code") { }

                // Text elements supplied externally or computed below
                textelement(ShiptoCode) { }   // <ShiptoCode>

                fieldelement(ShipToName; PurchaseHeader."Ship-to Name") { }
                fieldelement(ShipToAddress; PurchaseHeader."Ship-to Address") { }
                fieldelement(ShipToAddress2; PurchaseHeader."Ship-to Address 2") { }
                fieldelement(ShipToCity; PurchaseHeader."Ship-to City") { }
                fieldelement(ShipToState; PurchaseHeader."Ship-to County") { }
                fieldelement(ShipToPostCode; PurchaseHeader."Ship-to Post Code") { }
                fieldelement(ShipToCountry; PurchaseHeader."Ship-to Country/Region Code") { }

                textelement(TaxIdentType) { } // <TaxIdentType>

                fieldelement(ShipVia; PurchaseHeader."Shipment Method Code") { }

                // Your environment doesn't have these header fields.
                // Emit them as text and compute/leave blank as needed.
                textelement(PickupDate) { }     // <PickupDate>
                fieldelement(PaymentTerms; PurchaseHeader."Payment Terms Code") { }
                textelement(ConfirmTo) { }      // <ConfirmTo>
                textelement(PalletLabel) { }    // <PalletLabel>
                fieldelement(Buyer; PurchaseHeader."Purchaser Code") { }
                textelement(PhoneNo) { }        // <PhoneNo>

                // ----- Lines -----
                // <PurchaseLine> … </PurchaseLine>
                tableelement(PurchaseLine; "Purchase Line")
                {
                    // Link this child table to the parent header
                    LinkTable = PurchaseHeader;
                    LinkFields = "Document Type" = field("Document Type"),
                                  "Document No." = field("No.");

                    // --- Line fields ---
                    fieldelement(ItemNo; PurchaseLine."No.") { }
                    fieldelement(VendorItemNo; PurchaseLine."Vendor Item No.") { }

                    // If these are custom fields in your DB, keep them; otherwise rename/remove.
                    fieldelement(Brand; PurchaseLine.Brand) { }
                    fieldelement(Description; PurchaseLine.Description) { }
                    fieldelement(PackSize; PurchaseLine."Case Count/Pack") { }
                    fieldelement(VendorShelfLife; PurchaseLine."Vendor Guar. Shelf Life") { }

                    // Computed/text elements
                    textelement(OrderQty) { }   // <OrderQty>

                    // Standard field is usually "Unit of Measure Code"
                    fieldelement(UOM; PurchaseLine."Unit of Measure Code") { }

                    fieldelement(Pallet; PurchaseLine."Total Pallets") { }
                    textelement(UnitPrice) { }  // <UnitPrice>
                    textelement(TotalPrice) { } // <TotalPrice>

                    trigger OnAfterGetRecord()
                    var
                        LineQty: Decimal;
                        Price: Decimal;
                        LineTotal: Decimal;
                    begin
                        LineQty := PurchaseLine.Quantity;
                        Price := PurchaseLine."Direct Unit Cost";
                        LineTotal := Round(LineQty * Price, 0.01);

                        OrderQty := FormatDecimal(LineQty);
                        UnitPrice := FormatDecimal(Price);
                        TotalPrice := FormatDecimal(LineTotal);

                        if LineTotal > 0 then
                            TotalAmountAccum += LineTotal;
                    end;
                }

                // ----- Messages over lines -----
                // <Message><MSG>...</MSG></Message> for each line
                tableelement(PurchaseLine2; "Purchase Line")
                {
                    XmlName = 'Message';
                    LinkTable = PurchaseHeader;
                    LinkFields = "Document Type" = field("Document Type"),
                                 "Document No." = field("No.");

                    fieldelement(MSG; PurchaseLine2.Description)
                    {
                        XmlName = 'MSG';
                    }
                }

                // ----- Footer total under the header -----
                // <TotalAmount>123.45</TotalAmount>
                textelement(TotalAmount)
                {
                    trigger OnBeforePassVariable()
                    begin
                        TotalAmount := FormatDecimal(TotalAmountAccum);
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    // Reset accumulator per header
                    TotalAmountAccum := 0;

                    // Populate text elements that don't exist as fields in your environment
                    // If you later add custom fields, map them back to fieldelement(...)
                    PickupDate := FormatDate(PurchaseHeader."Document Date"); // fallback
                    PalletLabel := ''; // no native field; leave blank or set your own value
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
                    field(FilterByPONo; HeaderNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Order No. (optional)';
                        ToolTip = 'Filter export to a specific purchase order number.';
                    }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if HeaderNoFilter <> '' then
            PurchaseHeader.SetRange("No.", HeaderNoFilter);
    end;

    var
        TotalAmountAccum: Decimal;
        HeaderNoFilter: Code[20];

    local procedure FormatDecimal(D: Decimal): Text
    begin
        exit(Format(Round(D, 0.01), 0, '<Precision,2:2><Standard Format,0>'));
    end;

    local procedure FormatDate(Val: Date): Text
    begin
        if Val = 0D then
            exit('');
        exit(Format(Val, 0, 9)); // standard date formatting
    end;
}