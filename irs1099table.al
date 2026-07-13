tableextension 50210 "IRS1099VFBSetupExt" extends "IRS 1099 Vendor Form Box Setup"
{
    fields
    {
        field(50210; "Process Form by Remit-to"; Boolean)
        {
            Caption = 'Process Form by Remit-to(s)';
            DataClassification = CustomerContent;
        }
    }
}