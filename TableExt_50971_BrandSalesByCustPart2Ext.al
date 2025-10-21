tableextension 50971 "Brand Sales By Cust Part2 Ext." extends "Brand Sales By Cust Part2"
{
    fields
    {
        field(50000; "External Ref."; Code[50])
        {
            Caption = 'External Ref.';
            DataClassification = CustomerContent;
        }
    }
}