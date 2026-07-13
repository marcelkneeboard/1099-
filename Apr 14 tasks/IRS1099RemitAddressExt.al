tableextension 50214 "IRS1099RemitAddrExt" extends "Remit Address"
{
    fields
    {
        field(50214; "1099 Account Number"; Code[50])
        {
            Caption = '1099 Account Number';
            DataClassification = CustomerContent;
        }

        field(50215; "1099 TIN"; Text[30])
        {
            Caption = '1099 TIN';
            DataClassification = CustomerContent;
        }
    }
}