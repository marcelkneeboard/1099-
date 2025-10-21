tableextension 50952 "Export Document Header Ext." extends "Export Document Header"
{
    fields
    {
        field(50000; "External ID"; Code[50])
        {
            Caption = 'External ID';
            DataClassification = CustomerContent;
        }
    }
}