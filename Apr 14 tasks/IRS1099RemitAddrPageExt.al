pageextension 50215 "IRS1099RemitAddrPageExt" extends "Remit Address List"
{
    layout
    {
        addlast(Control1)
        {
            field("1099 Account Number"; Rec."1099 Account Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the account number used for IRS 1099 reporting.';
            }

            field("1099 TIN"; Rec."1099 TIN")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the TIN used for IRS 1099 reporting.';
            }
        }
    }
}