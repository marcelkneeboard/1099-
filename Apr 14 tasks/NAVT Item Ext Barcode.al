tableextension 50130 "NAVT Item Ext Barcode" extends Item
{
    fields
    {
        field(50137; "NAVT Barcode"; Code[50])
        {
            Caption = 'NAVT Barcode';
            DataClassification = CustomerContent;
        }
    }
}