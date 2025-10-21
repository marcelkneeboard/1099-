tableextension 50222 "W01 Ship-to Address Ext" extends "Ship-to Address" //222
{
    fields
    {
        // Removed field 10004 "UPS Zone" since it already exists in base table

        field(50000; "SED"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(51300; "EDI Ship-to ID"; Code[30])
        {
            DataClassification = CustomerContent;
        }

        field(37002060; "Default Delivery Route No."; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(37002061; "Default Delivery Stop No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }
}