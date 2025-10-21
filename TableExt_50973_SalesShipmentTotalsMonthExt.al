tableextension 50973 "Sales Shipment TotMonth Ext." extends "Sales Shipment Totals / Month"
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