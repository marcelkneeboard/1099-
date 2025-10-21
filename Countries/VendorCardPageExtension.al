pageextension 50786 "Vendor Card Ext 1" extends "Vendor Card" //26
{
    layout
    {
        // ---- General ----
        modify(County)
        {
            Caption = 'State / ZIP Code';
            ApplicationArea = All;
        }
        modify("Post Code")
        {
            Caption = 'ZIP Code';
            ApplicationArea = All;
        }
        modify("Balance (LCY)")
        {
            Caption = 'Balance ($)';
            ApplicationArea = All;
        }

        // ---- Invoicing ----
        modify("Pay-to Vendor No.")
        {
            Caption = 'Vendor No.';
            ApplicationArea = All;
        }
        modify("VAT Registration No.")
        {
            Caption = 'Tax Registration No.';
            ApplicationArea = All;
        }
        modify("VAT Bus. Posting Group")
        {
            Caption = 'Tax Bus. Posting Group';
            ApplicationArea = All;
        }

        // (No-op blocks removed to avoid “must add at least one property” errors)
    }

    actions
    {
        // No duplicate actions added. Uncomment or add your own safe custom action below if needed.

        /*
        addlast("&Purchases")
        {
            action(MyVendorCustomAction)
            {
                Caption = 'My Vendor Action';
                ApplicationArea = All;
                Image = Action;
                trigger OnAction()
                begin
                    Message('Custom action on Vendor %1', Rec."No.");
                end;
            }
        }
        */
    }
}