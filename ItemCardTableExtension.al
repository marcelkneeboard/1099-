tableextension 50711 "Item Spec Fields Ext" extends Item //27
{
    fields
    {
        field(50080; Density; Decimal)
        {
            Caption = 'Density';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5; // tweak as you like
        }
    }
}