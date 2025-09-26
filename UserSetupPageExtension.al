pageextension 50119 "User Setup Ext" extends "User Setup"
{
    layout
    {
        addlast(Control1) // ✅ this matches the real repeater name on page 119
        {
            // Uncomment only if fields exist in your tableextension of table 91
            // field("Allow Item Unblock"; "Allow Item Unblock") { ApplicationArea = All; }
            // field(AllowCountryCodeEdit; AllowCountryCodeEdit) { ApplicationArea = All; Caption = 'Allow Country Code Edit'; }
            // field(AllowCountryRecEdit; AllowCountryRecEdit) { ApplicationArea = All; Caption = 'Allow Country Registration Edit'; }
            // field("Allow Sales Order Creation"; "Allow Sales Order Creation") { ApplicationArea = All; }
        }
    }
}