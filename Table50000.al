table 50000 Reward
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Address"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Post Code"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "City"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Country"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Shipment Contact Phone No."; Text[30])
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