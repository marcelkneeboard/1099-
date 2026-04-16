table 50130 "NAVT Count Header"
{
    Caption = 'NAVT Count Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[50])
        {
            Caption = 'No.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(4; Status; Enum "NAVT Count Status")
        {
            Caption = 'Status';
        }
        field(5; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(6; "Created Date-Time"; DateTime)
        {
            Caption = 'Created Date-Time';
        }
        field(7; "Completed Date-Time"; DateTime)
        {
            Caption = 'Completed Date-Time';
        }
        field(8; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(9; "Count Notes"; Text[250])
        {
            Caption = 'Count Notes';
        }
        field(10; "Last Scan Input"; Text[100])
        {
            Caption = 'Last Scan Input';
        }
        field(11; "Blind Count"; Boolean)
        {
            Caption = 'Blind Count';
        }
        field(12; "Approval Required"; Boolean)
        {
            Caption = 'Approval Required';
        }
        field(13; "Approved By User ID"; Code[50])
        {
            Caption = 'Approved By User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(14; "Approved Date-Time"; DateTime)
        {
            Caption = 'Approved Date-Time';
        }
        field(15; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template".Name;
        }
        field(16; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}