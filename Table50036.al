table 50036 "Promo Line" //50036
{
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Promo Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(15; "Promo Description"; Text[200])
        {
            DataClassification = ToBeClassified;
        }

        field(16; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Item,Brand;
            OptionCaption = 'Item,Brand';
        }

        field(20; "Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(21; "Description"; Code[100])
        {
            DataClassification = ToBeClassified;
        }

        field(25; "Lot No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(27; "Filtered"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(30; "Promo Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(40; "Promo Discount Percent"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(50; "Promo Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(60; "Promo End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Promo Code", "Type", "Code")
        {
            Clustered = true;
        }
    }
}