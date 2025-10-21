pageextension 50101 "Purchase List Ext" extends "Purchase List" //53
{
    layout
    {
        // Add fields to the main Repeater (named Control1 in the base page)
        addlast(Control1)
        {
            // Identification
            field(Ext_No; Rec."No.") { Caption = 'No.'; }
            field(Ext_BuyFromVendorNo; Rec."Buy-from Vendor No.") { Caption = 'Buy-from Vendor No.'; }
            field(Ext_OrderAddressCode; Rec."Order Address Code") { Caption = 'Order Address Code'; }
            field(Ext_BuyFromVendorName; Rec."Buy-from Vendor Name") { Caption = 'Buy-from Vendor Name'; }

            // Dates & vendor refs
            field(Ext_RequestedReceiptDate; Rec."Requested Receipt Date") { Caption = 'Requested Receipt Date'; }
            field(Ext_VendorOrderNo; Rec."Vendor Order No.") { Caption = 'Vendor Order No.'; }
            field(Ext_PostingDate; Rec."Posting Date") { Caption = 'Posting Date'; }

            // Buy-from
            field(Ext_BuyFromPostCode; Rec."Buy-from Post Code") { Caption = 'Buy-from Post Code'; }
            field(Ext_BuyFromCountryRegion; Rec."Buy-from Country/Region Code") { Caption = 'Buy-from Country/Region Code'; }
            field(Ext_BuyFromContact; Rec."Buy-from Contact") { Caption = 'Buy-from Contact'; }

            // Pay-to
            field(Ext_PayToVendorNo; Rec."Pay-to Vendor No.") { Caption = 'Pay-to Vendor No.'; }
            field(Ext_PayToName; Rec."Pay-to Name") { Caption = 'Pay-to Name'; }
            field(Ext_PayToPostCode; Rec."Pay-to Post Code") { Caption = 'Pay-to Post Code'; }
            field(Ext_PayToCountryRegion; Rec."Pay-to Country/Region Code") { Caption = 'Pay-to Country/Region Code'; }
            field(Ext_PayToContact; Rec."Pay-to Contact") { Caption = 'Pay-to Contact'; }

            // Ship-to
            field(Ext_ShipToCode; Rec."Ship-to Code") { Caption = 'Ship-to Code'; }
            field(Ext_ShipToName; Rec."Ship-to Name") { Caption = 'Ship-to Name'; }
            field(Ext_ShipToPostCode; Rec."Ship-to Post Code") { Caption = 'Ship-to Post Code'; }
            field(Ext_ShipToCountryRegion; Rec."Ship-to Country/Region Code") { Caption = 'Ship-to Country/Region Code'; }
            field(Ext_ShipToContact; Rec."Ship-to Contact") { Caption = 'Ship-to Contact'; }

            // Logistics / ownership / currency
            field(Ext_ShortcutDim1; Rec."Shortcut Dimension 1 Code") { Caption = 'Shortcut Dimension 1 Code'; }
            field(Ext_ShortcutDim2; Rec."Shortcut Dimension 2 Code") { Caption = 'Shortcut Dimension 2 Code'; }
            field(Ext_LocationCode; Rec."Location Code") { Caption = 'Location Code'; }
            field(Ext_PurchaserCode; Rec."Purchaser Code") { Caption = 'Purchaser Code'; }
            field(Ext_AssignedUserID; Rec."Assigned User ID") { Caption = 'Assigned User ID'; }
            field(Ext_CurrencyCode; Rec."Currency Code") { Caption = 'Currency Code'; }
            field(Ext_ShipmentMethodCode; Rec."Shipment Method Code") { Caption = 'Shipment Method Code'; }
        }
    }
}