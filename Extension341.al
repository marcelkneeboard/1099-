tableextension 50341 "Item Discount Group Ext" extends "Item Discount Group"
{
    fields
    {
        field(50000; "Preserve Orig. Qty. Unit Price"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }
}