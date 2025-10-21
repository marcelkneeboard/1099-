pageextension 50748 "Customer Card Ext" extends "Customer Card"  //21
{
    layout
    {
        // === GENERAL (inject extras only; do not re-add base fields) ===
        addlast(General)
        {
            group(ExtGeneralAdditions)
            {
                Caption = 'Additional General';

                field("Region Code"; Rec."Region Code") { ApplicationArea = All; }
                field("Customer Date Format"; Rec."Customer Date Format") { ApplicationArea = All; }
                field("Customer Order Frequency"; Rec."Customer Order Frequency") { ApplicationArea = All; }
                field("Euler Coverage"; Rec."Euler Coverage") { ApplicationArea = All; }
                field("Euler Coverage Amount"; Rec."Euler Coverage Amount") { ApplicationArea = All; }
                field("AVR Eligible"; Rec."AVR Eligible") { ApplicationArea = All; }
                field("Planned Growth Percent"; Rec."Planned Growth Percent") { ApplicationArea = All; }
                field("Labeling Required"; Rec."Labeling Required") { ApplicationArea = All; }
                field("COVID19 Surcharge"; Rec."COVID19 Surcharge") { ApplicationArea = All; }
                field("COVID19 Surcharge Percent"; Rec."COVID19 Surcharge Percent") { ApplicationArea = All; }
                field("Customer Code"; Rec."Customer Code") { ApplicationArea = All; }
                field("Shipping Contact Phone No"; Rec."Shipping Contact Phone No") { ApplicationArea = All; }
            }
        }

        // === COMMUNICATION (new section) ===
        addlast(Content)
        {
            group(Ext_Communication)
            {
                Caption = 'Communication (Ext)';
                field("E-Mail 2"; Rec."E-Mail 2") { ApplicationArea = All; }
                field("MSDS Distribution"; Rec."MSDS Distribution") { ApplicationArea = All; }
                field("MSDS Frequency"; Rec."MSDS Frequency") { ApplicationArea = All; }
            }
        }

        // === INVOICING (inject extras only; skip base fields) ===
        addlast(Invoicing)
        {
            group(ExtInvoicingAdditions)
            {
                Caption = 'Additional Invoicing';

                field("Minimum Order Basis"; Rec."Minimum Order Basis") { ApplicationArea = All; }
                field("Minimum Order Unit of Measure"; Rec."Minimum Order Unit of Measure") { ApplicationArea = All; }
                field("Minimum Order Amount"; Rec."Minimum Order Amount") { ApplicationArea = All; }
                field("Use Sell-to Price Group"; Rec."Use Sell-to Price Group") { ApplicationArea = All; }
                field("Price Orders at Shipment"; Rec."Price Orders at Shipment") { ApplicationArea = All; }
                field("Allow Off-Invoice Allowance"; Rec."Allow Off-Invoice Allowance") { ApplicationArea = All; }
                field("Contract Items Only"; Rec."Contract Items Only") { ApplicationArea = All; }
                field("FOB Pricing"; Rec."FOB Pricing") { ApplicationArea = All; }
                field(INCOTERMS; Rec.INCOTERMS) { ApplicationArea = All; }
            }
        }

        // === PAYMENTS (no extra fields; 'Partner Type' is already on base) ===
        // If you have *custom* payment fields not on base, add them here.
        // addlast(Payments) { ... }

        // === SHIPPING (inject extras only; skip base fields like Location Code, Reserve, etc.) ===
        addlast(Shipping)
        {
            group(ExtShippingAdditions)
            {
                Caption = 'Additional Shipping';

                field("Lot Pref. Enforcement Level"; Rec."Lot Pref. Enforcement Level") { ApplicationArea = All; }
                field("Default Delivery Route No."; Rec."Default Delivery Route No.") { ApplicationArea = All; }
                field("Default Delivery Stop No."; Rec."Default Delivery Stop No.") { ApplicationArea = All; }
                field("Production Date Calc."; Rec."Production Date Calc.") { ApplicationArea = All; }
                field("Loading Container Calc."; Rec."Loading Container Calc.") { ApplicationArea = All; }
                field("VGM/Invoicing Calc."; Rec."VGM/Invoicing Calc.") { ApplicationArea = All; }
                field("Port Cut off Calc."; Rec."Port Cut off Calc.") { ApplicationArea = All; }
                field("Plant No."; Rec."Plant No.") { ApplicationArea = All; }
                field("Heat Treated Pallets"; Rec."Heat Treated Pallets") { ApplicationArea = All; }
                field("No Double Stacking"; Rec."No Double Stacking") { ApplicationArea = All; }
                field("Meat Inspection"; Rec."Meat Inspection") { ApplicationArea = All; }
                field("Sed Required"; Rec."Sed Required") { ApplicationArea = All; }
                field("Sales Weight Code"; Rec."Sales Weight Code") { ApplicationArea = All; }
                field("Sales Documents Footer Comment"; Rec."Sales Documents Footer Comment") { ApplicationArea = All; }
            }
        }

        // === FOREIGN TRADE (skip — the fields you added are already on base)
        // The base Customer Card already includes Bank Communication, Check Date Format, Check Date Separator.
        // Also the control name isn't "Foreign Trade", so targeting it caused the "control not found" error.

        // === EDI (new section) ===
        addlast(Content)
        {
            group(Ext_EDI)
            {
                Caption = 'EDI';

                field("EDI Customer"; Rec."EDI Customer") { ApplicationArea = All; }
                field("EDI Customer ID"; Rec."EDI Customer ID") { ApplicationArea = All; }
                field("EDI ID"; Rec."EDI ID") { ApplicationArea = All; }
                field("EDI Qualifier"; Rec."EDI Qualifier") { ApplicationArea = All; }
                field("EDI Group ID"; Rec."EDI Group ID") { ApplicationArea = All; }
                field("EDI Import No."; Rec."EDI Import No.") { ApplicationArea = All; }
                field("EDI Export Doc. Path"; Rec."EDI Export Doc. Path") { ApplicationArea = All; }
                field("Export Start Date"; Rec."Export Start Date") { ApplicationArea = All; }
                field("EDI Import Path"; Rec."EDI Import Path") { ApplicationArea = All; }
                field("FTP Site"; Rec."FTP Site") { ApplicationArea = All; }
                field("FTP User Name"; Rec."FTP User Name") { ApplicationArea = All; }
                field("FTP Password"; Rec."FTP Password") { ApplicationArea = All; }
                field("Upload Path"; Rec."Upload Path") { ApplicationArea = All; }
                field("Download Path"; Rec."Download Path") { ApplicationArea = All; }
                field(ETA; Rec.ETA) { ApplicationArea = All; }
            }
        }
    }
}