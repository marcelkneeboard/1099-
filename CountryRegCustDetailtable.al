table 50152 "Country Reg. Customer Detail" //50152
{
    Caption = 'Country Reg. Customer Detail';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = SystemMetadata;
            AutoIncrement = true;
        }
        field(2; Select; Boolean)
        {
            Caption = 'Select';
            DataClassification = ToBeClassified;
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = Customer,ShipTo,Other;
            OptionCaption = 'Customer,Ship-to,Other';
        }
        field(4; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(5; Titular; Text[100])
        {
            Caption = 'Titular';
            DataClassification = ToBeClassified;
        }
        field(6; "Receipt No."; Code[50])
        {
            Caption = 'Receipt No.';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}