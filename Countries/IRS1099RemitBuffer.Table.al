table 50219 "IRS1099 Remit Buffer"
{
    Caption = 'IRS 1099 Remit Buffer';
    DataClassification = CustomerContent;
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }

        field(2; "Parent Entry No."; Integer)
        {
            Caption = 'Parent Entry No.';
        }

        field(3; "Detail Line"; Boolean)
        {
            Caption = 'Detail Line';
        }

        field(10; "Period No."; Code[20])
        {
            Caption = 'Period No.';
        }

        field(11; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
        }

        field(12; "Form No."; Code[20])
        {
            Caption = 'Form No.';
        }

        field(13; "Form Box No."; Code[20])
        {
            Caption = 'Form Box No.';
        }

        field(14; "Remit-to Code"; Code[20])
        {
            Caption = 'Remit-to Code';
            TableRelation = "Remit Address".Code
                where("Vendor No." = field("Vendor No."));
        }

        field(15; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
        }

        field(20; "Calculated Amount"; Decimal)
        {
            Caption = 'Calculated Amount';
        }

        field(21; "Adjustment Amount"; Decimal)
        {
            Caption = 'Adjustment Amount';
        }

        field(22; "Reporting Amount"; Decimal)
        {
            Caption = 'Reporting Amount';
        }

        field(23; "Minimum Reportable Amount"; Decimal)
        {
            Caption = 'Minimum Reportable Amount';
        }

        field(24; "Include In 1099"; Boolean)
        {
            Caption = 'Include In 1099';
        }

        field(30; "Vendor Ledger Entry No."; Integer)
        {
            Caption = 'Vendor Ledger Entry No.';
            TableRelation = "Vendor Ledger Entry"."Entry No.";
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Grouping;
        "Period No.",
            "Vendor No.",
            "Form No.",
            "Remit-to Code",
            "Form Box No.",
            "Detail Line")
        {
        }

        key(Details; "Parent Entry No.", "Detail Line")
        {
        }
    }
}