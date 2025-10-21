pageextension 50156 "Country Reg. Item List Ext" extends "Country Reg. Item List" //50151
{
    layout
    {
        // Example: add extra fields (only if they exist in the table)
        addafter("Registration Expiration")
        {
            // field("Preference Criterion"; Rec."Preference Criterion") { ApplicationArea = All; }
        }
    }

    // No actions here — the base page already has CreateExcelSheet
}