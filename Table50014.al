table 50014 "Lot Availability" //50014
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Lot No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Inventory"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Brand Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Qty. on Sales Order"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Qty. on Purchase Order"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Qty. Available"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50106; "Customer Gaur. Shelf Life"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50200; "Expiration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50201; "Item Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50202; "Pack Size"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50203; "Purchasing Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50204; "Average Shelf Life"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Item No.", "Lot No.")
        {
            Clustered = true;
        }
    }
}