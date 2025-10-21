pageextension 50059 "S&R Setup Ext" extends "Sales & Receivables Setup" //459
{
    layout
    {
        // Caption tweaks on existing standard fields
        modify("Allow VAT Difference")
        {
            Caption = 'Allow Tax Difference';
        }
        modify("VAT Bus. Posting Gr. (Price)")
        {
            Caption = 'Tax Bus. Posting Gr. (Price)';
        }

        // Add your custom group & fields (instead of modify)
        addlast(Content)
        {
            group("TF Custom")
            {
                Caption = 'TF Custom';

                field("CSR Manager Role"; Rec."CSR Manager Role")
                {
                    ApplicationArea = All;
                }
                field("Super User Impersonate CSR"; Rec."Super User Impersonate CSR")
                {
                    ApplicationArea = All;
                    // Keep your requested caption text
                    Caption = 'Allow Super Use tor Impersonate CSR Manager';
                }
                field("Use Order Date For Pricing"; Rec."Use Order Date For Pricing")
                {
                    ApplicationArea = All;
                    Caption = 'Use Order Date on SO';
                }
                field("Customer Price Override"; Rec."Customer Price Override")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Price Overrides Other Prices';
                }
            }
        }
    }
}