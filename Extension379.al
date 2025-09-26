tableextension 50379 "Detailed Cust. Ledg. Entry Ext" extends "Detailed Cust. Ledg. Entry"
{
    fields
    {
        field(50000; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
        }

        field(50001; "Salesperson Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }
}