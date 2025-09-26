table 50073 "Off Invoice Allowance Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Allowance Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Both,Order,Invoice;
            OptionCaption = 'Both,Order,Invoice';
        }

        field(3; "Sales Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Customer,Customer_Price_Group,All_Customers;
            OptionCaption = 'Customer,Customer Price Group,All Customers';
        }

        field(4; "Sales Code"; Code[20]) { DataClassification = ToBeClassified; }

        field(5; "Basis"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Weight,Volume,Quantity,Amount;
            OptionCaption = 'Weight,Volume,Quantity,Amount';
        }

        field(6; "Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Amount,Percent;
            OptionCaption = 'Amount,Percent';
        }

        field(7; "Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(8; "Starting Date"; Date) { DataClassification = ToBeClassified; }
        field(9; "Ending Date"; Date) { DataClassification = ToBeClassified; }
        field(10; "Minimum Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(11; "Tax Excludes Allowance"; Boolean) { DataClassification = ToBeClassified; }
        field(12; "G/L Account"; Code[20]) { DataClassification = ToBeClassified; }
        field(13; "Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(100; "Allowance"; Decimal) { DataClassification = ToBeClassified; }
        field(50000; "Brand Filter"; Text[250]) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Allowance Code", "Document Type", "Sales Type", "Sales Code", "Unit of Measure Code", "Starting Date")
        {
            Clustered = true;
        }
    }
}