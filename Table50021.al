table 50021 "Case Sales by Customer Part" //50021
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
        field(15; "Current Month Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "YTD Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Last Year Sales"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "YTD Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Budget Filter"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "YTD Budget Filter"; Date)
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
        field(24; "Salesperson Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "YTD Costs"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Customer Order Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Weekly,BiWeekly,Monthly,Quarterly,NA,Bimonthly,New_Account,Varies;
            OptionCaption = 'Weekly,BiWeekly,Monthly,Quarterly,N/A,Bimonthly,New Account,Varies';
        }
        field(27; "SO Exists"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Planned Growth Percent"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "YTD Profit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "LYTD Profit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Salesperson Filter"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Customer Filter"; Code[250])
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