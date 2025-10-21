table 50038 "EDI Transaction Line" //50038
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Sequence"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Indent"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Value"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Type"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }
}