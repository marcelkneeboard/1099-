table 50013 "Aged AP Totals" //50013
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Vendor Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "30 Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "30 Days Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "60 Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "60 Days Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "90 Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "90 Days Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Current"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Current Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Balance Due"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Vendor No.")
        {
            Clustered = true;
        }
    }
}