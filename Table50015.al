table 50015 "Credit Returns Part" //50015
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
        field(9; "Return Reason Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Return Reason Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "User ID"; Code[50])
        {
            DataClassification = ToBeClassified;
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
        field(19; "Salesperson Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Customer No.", "Return Reason Code")
        {
            Clustered = true;
        }
    }
}