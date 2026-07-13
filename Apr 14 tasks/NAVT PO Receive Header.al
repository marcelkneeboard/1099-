table 50811 "NAVT PO Receive Header"
{
    Caption = 'NAVT PO Receive Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[50])
        {
            Caption = 'No.';
        }
        field(2; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor."No.";
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(5; Status; Enum "NAVT Receive Status")
        {
            Caption = 'Status';
        }
        field(6; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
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
        field(11; "Receiver Notes"; Text[250])
        {
            Caption = 'Receiver Notes';
        }
        field(12; "ASN No."; Code[50])
        {
            Caption = 'ASN No.';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }

        key(Key2; "Purchase Order No.")
        {
        }
    }
}