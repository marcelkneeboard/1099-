tableextension 50337 "Reservation Entry Ext" extends "Reservation Entry" //337
{
    fields
    {
        // --- TF custom fields ---
        field(50000; "Expiration Date TF"; Date)
        {
            DataClassification = CustomerContent; // W01 102518
        }
        field(50001; "SO Exists"; Boolean)
        {
            DataClassification = CustomerContent; // W01 111318
        }
        field(50002; "PO Exists"; Boolean)
        {
            DataClassification = CustomerContent; // W01 111318
        }
        field(50003; "Shipment Date TF"; Date)
        {
            DataClassification = CustomerContent; // W01 111318
        }
        field(50004; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent; // W01 031020
        }
        field(50005; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent; // W01 031020
        }
        field(50006; "PO No. From SO"; Code[20])
        {
            DataClassification = CustomerContent; // W01 080620
        }
        field(50007; "Purchasing Code From SO"; Code[20])
        {
            DataClassification = CustomerContent; // W01 080620
        }

        // --- PR custom fields (lot/alt qty extras) ---
        field(37002020; "Phys. Inventory"; Boolean)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002022; "Qty. (Calculated)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002023; "Qty. (Phys. Inventory)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.61
        }
        field(37002024; "New Lot Status Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002026; "Supplier Lot No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002027; "Lot Creation Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(37002028; "Country/Region of Origin Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }

        // --- Alt. quantity fields ---
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002082; "Qty. to Handle (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002084; "Qty. to Invoice (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002088; "Qty. (Alt.) (Calculated)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002089; "Qty. (Alt.) (Phys. Inventory)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
    }
}