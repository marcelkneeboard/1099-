pageextension 50139 "NAVT Item Card Ext Barcode" extends "Item Card"
{
    layout
    {
        addlast(Item)
        {
            field("NAVT Barcode"; Rec."NAVT Barcode")
            {
                ApplicationArea = All;
            }
        }
    }
}