tableextension 50312 "Purchases & Payables Setup Ext" extends "Purchases & Payables Setup" //312
{
    fields
    {
        // --- Custom fields that do NOT exist in the base table ---

        field(50003; "Last Customer PO Number Suffix"; Text[5])
        {
            DataClassification = CustomerContent; // TRF0008
        }

        field(37002020; "Check COO at Order Release"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002060; "Pickup Load Nos."; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.06
        }

        field(37002660; "Shortcut Extra Charge 1 Code"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.01
        }
        field(37002661; "Shortcut Extra Charge 2 Code"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.01
        }
        field(37002662; "Shortcut Extra Charge 3 Code"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.01
        }
        field(37002663; "Shortcut Extra Charge 4 Code"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.01
        }
        field(37002664; "Shortcut Extra Charge 5 Code"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.70.01
        }

        field(37002685; "Commodity Order Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }
    }
}