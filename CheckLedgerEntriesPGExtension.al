pageextension 50194 "CheckLedgerEntries Ext" extends "Check Ledger Entries" //374
{
    layout
    {
        // Example: change a caption without re-adding the field
        modify("Bank Payment Type")
        {
            Caption = 'Payment Type';
        }

        // Add your own column ONLY if the field exists on the source table
        // (extend the table first if it does not).
        // addafter("Document No.")
        // {
        //     field("My Extra Info"; Rec."My Extra Info")
        //     {
        //         ApplicationArea = All;
        //         Caption = 'My Extra Info';
        //     }
        // }
    }

    actions
    {
        // Do NOT recreate base actions like “Void Check” or “Navigate”.
        // If you want your own custom action, put it in a valid container.

        addlast(Processing)
        {
            action(MyCustomAction)
            {
                ApplicationArea = All;
                Caption = 'Export For Audit';
                // Promoted = true; PromotedCategory = Process; // optional
                trigger OnAction()
                begin
                    // Your logic here
                    Message('Exporting entry %1', Rec."Entry No.");
                end;
            }
        }
    }
}