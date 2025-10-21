table 50031 "Purchase & Sales Order" //50031
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Purchase Order No."; Code[50]) { DataClassification = ToBeClassified; }
        field(2; "Purchase Line No."; Integer) { DataClassification = ToBeClassified; }
        field(3; "Sales Order No."; Code[50]) { DataClassification = ToBeClassified; }
        field(4; "Sales Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(5; "Sales Order Qty"; Decimal) { DataClassification = ToBeClassified; }
        field(6; "Rem. Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(7; "Lot No."; Code[50]) { DataClassification = ToBeClassified; }
        field(8; "Purchase order Qty"; Decimal) { DataClassification = ToBeClassified; }
        field(9; "No"; Code[50]) { DataClassification = ToBeClassified; }
        field(10; "Description"; Text[150]) { DataClassification = ToBeClassified; }
        field(11; "Vendor No"; Code[50]) { DataClassification = ToBeClassified; }
        field(12; "Vendor Name"; Text[150]) { DataClassification = ToBeClassified; }
        field(13; "Customer No"; Code[50]) { DataClassification = ToBeClassified; }
        field(14; "Customer Name"; Text[150]) { DataClassification = ToBeClassified; }

        field(15; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Open,Closed;
            OptionCaption = 'Open,Closed';
        }

        field(16; "Sales Order Updated"; Boolean) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Purchase Order No.", "Purchase Line No.")
        {
            Clustered = true;
        }
    }
}