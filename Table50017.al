table 50017 "Customer Sales Part" //50017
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
        field(3; "MTD"; Decimal)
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
        field(7; "LYTD"; Decimal)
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
        field(12; "PYMTD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "PYMTD Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Country Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Customer Order Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Weekly,BiWeekly,Monthly,Quarterly,NA,Bimonthly,New_Account,Varies;
            OptionCaption = 'Weekly,BiWeekly,Monthly,Quarterly,N/A,Bimonthly,New Account,Varies';
        }
        field(16; "Responsibility Center"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Responsibility Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Responsibility Center Filter"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "SO Exists"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "LYTS"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "LYTS Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Salesperson Code"; Code[20])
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