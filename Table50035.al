table 50035 "Promo Code" //50035
{
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Code"; Code[50]) { DataClassification = ToBeClassified; }
        field(20; "Description"; Text[200]) { DataClassification = ToBeClassified; }
        field(30; "Account No."; Code[20]) { DataClassification = ToBeClassified; }

        field(35; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Buy_One_Get_One,Discount;
            OptionCaption = ',Buy One Get One,Discount';
        }

        field(39; "Discount Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Percentage,Amount,Fixed_Price;
            OptionCaption = ',Percentage,Amount,Fixed Price';
        }

        field(40; "Discount"; Decimal) { DataClassification = ToBeClassified; }
        field(50; "Start Date"; Date) { DataClassification = ToBeClassified; }
        field(60; "End Date"; Date) { DataClassification = ToBeClassified; }
        field(100; "Shipment Days"; Integer) { DataClassification = ToBeClassified; }
        field(101; "Minimum Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(102; "Delivered By"; Date) { DataClassification = ToBeClassified; }
        field(103; "Valid for Qty. of Orders"; Integer) { DataClassification = ToBeClassified; }

        field(104; "Minimum Quantity Per"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Item,Brand;
            OptionCaption = 'Item,Brand';
        }

        field(105; "Increment Quantity"; Integer) { DataClassification = ToBeClassified; }
        field(106; "Free Quantity Per Increment"; Integer) { DataClassification = ToBeClassified; }
        field(107; "Promo Item No."; Code[20]) { DataClassification = ToBeClassified; }
        field(108; "Allow Multiples"; Boolean) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}