table 50016 "Customer Statistics Part" //50016
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "CM Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "CY Avg Collection Period"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "YTD Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "LY Avg Collection Period"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "LY Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "YTD Payments"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "LY Payments"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "CM Payments"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Balance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "YTD Credits"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "LY Credits"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Salesperson Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Customer No.")
        {
            Clustered = true;
        }
    }
}