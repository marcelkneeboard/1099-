tableextension 50336 "Tracking Specification Ext" extends "Tracking Specification" //336
{
    fields
    {
        // --- Custom fields (avoid base duplicates) ---
        field(37002020; "Phys. Inventory"; Boolean)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002021; "Release Date"; Date)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002022; "Qty. (Calculated)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002023; "Qty. (Phys. Inventory)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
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

        // --- Alt. quantity tracking ---
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002082; "Qty. to Handle (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.61
        }
        field(37002083; "Quantity Handled (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002084; "Qty. to Invoice (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002085; "Quantity Invoiced (Alt.)"; Decimal)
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