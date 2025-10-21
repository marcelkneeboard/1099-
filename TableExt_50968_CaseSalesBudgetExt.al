tableextension 50968 "Case Sales Budget Ext." extends "Case Sales Budget"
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