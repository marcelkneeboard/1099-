table 50006 "Sales Shipment Part" //50006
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
        field(3; "Current Week"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Current Week Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Next Week"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Next Week Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "2 Weeks"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "2 Weeks Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "User ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Responsibility Center"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Responsibility Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Salesperson Code"; Code[20])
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