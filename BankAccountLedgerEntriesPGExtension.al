pageextension 50193 "BankAccLedgEntries Ext" extends "Bank Account Ledger Entries" //372
{
    layout
    {
        // Example: change a caption without re-adding the field
        modify("Amount (LCY)")
        {
            Caption = 'Amount ($)';
        }

        // If you need to add your own custom field/column, do it like this (uncomment + adjust):
        // addafter("Amount (LCY)")
        // {
        //     field("My Custom Column"; Rec."My Custom Field")
        //     {
        //         ApplicationArea = All;
        //         Caption = 'My Custom Column';
        //     }
        // }
    }

    actions
    {
        // Don’t try to place actions in a “Promoted” area (that’s a property, not an area).
        // Use one of the valid action containers: Processing, Navigation, Reporting, etc.

        addlast(Processing)
        {
            // Example: your own action (leave base actions like “Reverse Transaction” alone)
            action(DepositLinesExt)
            {
                Caption = 'Deposit Lines';
                ApplicationArea = All;
                // Promoted = true; PromotedCategory = Process; // optional
                trigger OnAction()
                begin
                    // TODO: open your target page/report here, e.g.:
                    // Page.Run(Page::"Bank Deposit Lines", Rec);  // only if that page exists in your app
                    Message('Open deposit lines for entry %1', Rec."Entry No.");
                end;
            }
        }
    }
}