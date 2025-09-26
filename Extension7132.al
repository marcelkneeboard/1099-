tableextension 50732 "Item Budget Name Ext" extends "Item Budget Name"
{
    fields
    {
        // Custom flag (W01)
        field(75000; "Use in Role Center Part"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }
}