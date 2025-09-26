pageextension 50775 "Cust. Ledger Entries Ext" extends "Customer Ledger Entries"
{
    layout
    {
        // All fields you listed already exist on the base page.
        // Add NEW fields only if they exist on table 21 "Cust. Ledger Entry" (or a tableextension).
        // Example: add a custom field after "Amount" (uncomment only if the field exists):
        /*
        addafter(Amount)
        {
            field("My Custom Flag"; Rec."My Custom Flag")
            {
                ApplicationArea = All;
                ToolTip = 'Shows my custom flag for this entry.';
            }
        }
        */

        // To change a caption or tooltip of an existing field, use modify (safe — doesn’t duplicate):
        /*
        modify("Original Amt. (LCY)")
        {
            Caption = 'Original Amt. ($)';
        }
        */
    }

    actions
    {
        // All actions you listed already exist on the base page.
        // Add NEW actions in an existing action area. The page has standard groups like Entry, Functions, etc.
        // Example: add a custom action to the Functions group (won’t collide with built-ins):
        /*
        addlast("&Functions")
        {
            action(MyCustomProcess)
            {
                Caption = 'My Custom Process';
                ApplicationArea = All;
                Image = Action;
                trigger OnAction()
                begin
                    Message('Ran My Custom Process on entry %1.', Rec."Entry No.");
                end;
            }
        }
        */

        // If you only need to change an existing action’s caption/visibility, use modify:
        /*
        modify("Reverse Transaction")
        {
            Caption = 'Reverse/Undo Transaction';
        }
        */
    }
}