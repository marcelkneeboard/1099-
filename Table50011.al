table 50011 "Brand Shipment Totals Part" //50011
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Totals"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Brand Name"; Text[50])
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
    }

    keys
    {
        key(PK; "Totals")
        {
            Clustered = true;
        }
    }
}