tableextension 50821 "Purchase Header ED Ext" extends "Purchase Header"
{
    fields
    {
        field(50000; "EDI PO Generated"; Boolean)
        {
            Caption = 'EDI PO Generated';
            DataClassification = CustomerContent;
        }
        field(50001; "EDI PO Gen. Date"; Date)
        {
            Caption = 'EDI PO Gen. Date';
            DataClassification = CustomerContent;
        }
    }
}