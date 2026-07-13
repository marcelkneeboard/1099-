pageextension 50217 "IRS1099AdjPageExt" extends 10054
{
    layout
    {
        addlast(Content)
        {
            field("Remit-to Code"; Rec."Remit-to Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Remit-to Code for this 1099 adjustment.';
            }
        }
    }
}