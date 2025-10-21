table 50007 "Sales Shipment Totals" //50007
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Totals"; Code[20])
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
        field(9; "Customer Filter"; Text[250])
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
        field(12; "Shipment Method Code Filter"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Salesperson Filter"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "3 Weeks"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "3 Weeks Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "4+ Weeks"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "4 Weeks Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Show Extended"; Boolean)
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