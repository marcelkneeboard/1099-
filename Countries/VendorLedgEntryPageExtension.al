pageextension 50789 "Vendor Ledg. Entries Ext" extends "Vendor Ledger Entries" //29
{
    layout
    {
        // Caption tweaks to show dollars instead of LCY text
        modify("Original Amt. (LCY)")
        {
            Caption = 'Original Amt. ($)';
            ApplicationArea = All;
        }

        modify("Amount (LCY)")
        {
            Caption = 'Amount ($)';
            ApplicationArea = All;
        }

        modify("Remaining Amt. (LCY)")
        {
            Caption = 'Remaining Amt. ($)';
            ApplicationArea = All;
        }
    }

    actions
    {
        // Add a harmless utility action under the Functions container.
        // (All base actions you listed already exist—re-adding them would cause duplicates.)
        addlast(processing)
        {
            group("Extensions")
            {
                Caption = 'Extensions';
                action(RefreshListExt)
                {
                    Caption = 'Refresh List';
                    Image = Refresh;
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }
}