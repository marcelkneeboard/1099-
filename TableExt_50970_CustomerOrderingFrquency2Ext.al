tableextension 50970 "Customer Ordering Frqu 2 Ext." extends "Customer Ordering Frquency 2"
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
