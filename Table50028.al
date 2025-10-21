table 50028 "Item Sales MOQ" //50028
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Item,"Item Category","Product Group","All Items";
            OptionCaption = 'Item,Item Category,Product Group,All Items';
        }
        field(2; "Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(3; "Sales Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Customer,"Customer Price Group","All Customers";
            OptionCaption = 'Customer,Customer Price Group,All Customers';
        }
        field(4; "Sales Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(5; "Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(8; "Brand Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(10; "Blocked"; Boolean) { DataClassification = ToBeClassified; }
        field(14; "Minimum Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(15; "Minimum Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(18; "Multiplier"; Decimal) { DataClassification = ToBeClassified; }
        field(20; "Starting Date"; Date) { DataClassification = ToBeClassified; }
        field(21; "Ending Date"; Date) { DataClassification = ToBeClassified; }
        field(100; "Code Description"; Text[50]) { DataClassification = ToBeClassified; }
        field(110; "Sales Code Description"; Text[50]) { DataClassification = ToBeClassified; }
        field(120; "Customer Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Type", "Code", "Sales Type", "Sales Code")
        {
            Clustered = true;
        }
    }
}