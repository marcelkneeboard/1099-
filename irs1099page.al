pageextension 50211 "IRS1099VFBSetupPageExt" extends "IRS 1099 Vendor Form Box Setup"
{
    layout
    {
        addlast(Content)
        {
            field("Process Form by Remit-to"; Rec."Process Form by Remit-to")
            {
                ApplicationArea = All;
                Caption = 'Process Form by Remit-to(s)';
                ToolTip = 'Specifies whether forms are created separately for each Vendor Remit-to Code.';
            }
        }
    }
}