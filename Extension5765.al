tableextension 50765 "Warehouse Request Ext" extends "Warehouse Request" //5765
{
    fields
    {
        // NOTE: Do not modify DataClassification on existing fields.
        // The field "Shipping Agent Service Code" already exists in the base table.
        // We simply do NOT redeclare or modify it.

        // ---- NEW CUSTOM FIELDS ----
        field(50000; "Shipping Date"; Date)
        {
            DataClassification = CustomerContent; // TRF0015
        }
        field(50001; "Appointment Time"; Time)
        {
            DataClassification = CustomerContent; // TRF0015
        }
        field(50100; "Pickup Date"; Date)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50101; "Pickup Time"; Time)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50102; "Sailing Date"; Date)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50103; "Appointment No."; Code[20])
        {
            DataClassification = CustomerContent; // W01
        }
        field(50104; "Ship-to Name"; Text[50])
        {
            DataClassification = CustomerContent; // W01
        }
        field(50105; "Total Pallets"; Decimal)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50106; "Total Cases Receiving"; Decimal)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50107; "Total Pallets Receiving"; Decimal)
        {
            DataClassification = CustomerContent; // W01
        }
        field(50108; "Total Cases"; Decimal)
        {
            DataClassification = CustomerContent; // W01 081818
        }

        field(11028580; "Delivery Trip"; Code[20])
        {
            DataClassification = CustomerContent; // N138F000
        }
        field(11028583; "Warehouse Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(37002060; "Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002061; "Weight"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002062; "Volume"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002063; "Delivery Stop No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002064; "Delivery Route No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }
}