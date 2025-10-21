table 50001 "Brand Category" //50001
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Description"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}