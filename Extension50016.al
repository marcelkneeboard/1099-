tableextension 50539 "Sales Line History Ext" extends "Sales Line History" //50016
{
    fields
    {
        modify("Manufacturer Plant")
        {
            Caption = 'Manufacturer Plant'; // any harmless property change
        }
        // Omit all other fields if you don’t need to change anything about them
    }
}