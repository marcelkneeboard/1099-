pageextension 50032 "OffInvAllowanceLinesExt" extends "Off Invoice Allowance Lines"
{
    // Intentionally no layout changes.
    // The base page already includes all the fields you listed:
    // "Allowance Code", "Document Type", "Sales Type", "Sales Code",
    // Basis, Method, Amount, "Starting Date", "Ending Date",
    // "Minimum Quantity", "Tax Excludes Allowance",
    // "G/L Account", "Unit of Measure Code", Allowance.

    // Add new actions, fields, or tweaks later once you confirm targets exist.
    // Example (keep commented until you’re ready):
    /*
    actions
    {
        addlast(processing)
        {
            action(RecalcAllowances)
            {
                Caption = 'Recalculate';
                Image = Calculate;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    // your code here
                end;
            }
        }
    }
    */
}