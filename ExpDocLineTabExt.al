tableextension 50954 "Export Document Line Ext." extends "Export Document Line"
{
    fields
    {
        field(50000; "Note"; Text[100])
        {
            Caption = 'Note';
            DataClassification = CustomerContent;
        }
    }
}