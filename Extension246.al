tableextension 50246 "W01 Requisition Line Ext" extends "Requisition Line" //Requisition Line
{
    fields
    {
        field(50000; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(50100; "Sales Ship-To Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(50101; "Sales Ship-To Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(37002000; "Pre-Process"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002001; "Equipment Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }
}