table 50020 "Brand by SO" //50020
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
        field(3; "Current Month"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "CM Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "YTD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "YTD Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Last Year"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "LY Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "User ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Responsibility Center"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Responsibility Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Responsibility Center Filter"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Brand Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Brand Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Current Month Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "YTD Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Last Year Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "LTY Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "LTY Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "LTY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Salesperson Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Sales Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Customer No.", "Brand Code", "Sales Order No.")
        {
            Clustered = true;
        }
    }
}