table 50857 "NAVT Pick Header"
{
    Caption = 'NAVT Pick Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[50])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer."No.";
        }
        field(4; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; Status; Enum "NAVT Pick Status")
        {
            Caption = 'Status';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(7; "Created Date-Time"; DateTime)
        {
            Caption = 'Created Date-Time';
        }
        field(8; "Started Date-Time"; DateTime)
        {
            Caption = 'Started Date-Time';
        }
        field(9; "Completed Date-Time"; DateTime)
        {
            Caption = 'Completed Date-Time';
        }
        field(10; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(11; "Picker Notes"; Text[250])
        {
            Caption = 'Picker Notes';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }

        key(Key2; "Sales Order No.")
        {
        }
    }
}