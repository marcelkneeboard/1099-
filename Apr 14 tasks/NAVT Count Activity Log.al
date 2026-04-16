table 50133 "NAVT Count Activity Log"
{
    Caption = 'NAVT Count Activity Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Document No."; Code[50])
        {
            Caption = 'Document No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; "Activity Date-Time"; DateTime)
        {
            Caption = 'Activity Date-Time';
        }
        field(6; Action; Text[100])
        {
            Caption = 'Action';
        }
        field(7; Details; Text[250])
        {
            Caption = 'Details';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(9; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(10; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Error Flag"; Boolean)
        {
            Caption = 'Error Flag';
        }
        field(12; "Error Message"; Text[250])
        {
            Caption = 'Error Message';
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