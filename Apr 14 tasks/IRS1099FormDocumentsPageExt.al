pageextension 50213 "IRS1099FormDocsPageExt" extends "IRS 1099 Form Documents"
{
    layout
    {
        addlast(Content)
        {
            field("Remit-to Code"; Rec."Remit-to Code")
            {
                ApplicationArea = All;
                Caption = 'Remit-to Code';
                ToolTip = 'Specifies the Vendor Remit-to Code used for this 1099 form document.';
            }
        }
    }
}