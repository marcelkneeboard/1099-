table 50005 "Sales Invoice Brand FactBox" //50005
{
    DataClassification = ToBeClassified;

    fields
    {
        field(3; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Brand"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Total Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Total Cases"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Total Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Total Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Total Cubic"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Current Month"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "CM Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "YTD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "YTD Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Last Year"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "LY Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Current Month Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "YTD Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Last Year Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "LTY Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "LTY Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "LTY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Zero Quantity"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Document No.")
        {
            Clustered = true;
        }
    }
}