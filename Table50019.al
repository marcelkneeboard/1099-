table 50019 "Item Cost Part" //50019
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Item Description"; Text[50])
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
        field(5; "180 Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "180 Days Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "360 Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "360 Days Filter"; Date)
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
        field(11; "30 Days Actual Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Current Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Previous Month Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "180 Day Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "360 Day Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Last Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Item No.")
        {
            Clustered = true;
        }
    }
}