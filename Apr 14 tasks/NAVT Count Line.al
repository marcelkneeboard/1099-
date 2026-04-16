table 50131 "NAVT Count Line"
{
    Caption = 'NAVT Count Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[50])
        {
            Caption = 'Document No.';
            TableRelation = "NAVT Count Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(7; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(8; Barcode; Code[50])
        {
            Caption = 'Barcode';
        }
        field(9; "Expected Qty."; Decimal)
        {
            Caption = 'Expected Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Counted Qty."; Decimal)
        {
            Caption = 'Counted Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Recount Qty."; Decimal)
        {
            Caption = 'Recount Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Final Count Qty."; Decimal)
        {
            Caption = 'Final Count Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Variance Qty."; Decimal)
        {
            Caption = 'Variance Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Variance %"; Decimal)
        {
            Caption = 'Variance %';
            DecimalPlaces = 0 : 5;
        }
        field(15; "Approval Required"; Boolean)
        {
            Caption = 'Approval Required';
        }
        field(16; "Approval Status"; Enum "NAVT Approval Status")
        {
            Caption = 'Approval Status';
        }
        field(17; "Threshold Exceeded"; Boolean)
        {
            Caption = 'Threshold Exceeded';
        }
        field(18; "Recount Required"; Boolean)
        {
            Caption = 'Recount Required';
        }
        field(19; "Recount Done"; Boolean)
        {
            Caption = 'Recount Done';
        }
        field(20; "Adjustment Created"; Boolean)
        {
            Caption = 'Adjustment Created';
        }
        field(21; Alert; Text[250])
        {
            Caption = 'Alert';
        }
        field(22; Status; Enum "NAVT Count Status")
        {
            Caption = 'Status';
        }
        field(23; "Counted By User ID"; Code[50])
        {
            Caption = 'Counted By User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(24; "Last Updated Date-Time"; DateTime)
        {
            Caption = 'Last Updated Date-Time';
        }
        field(25; "Lot Expiration Date"; Date)
        {
            Caption = 'Lot Expiration Date';
        }
        field(26; "Shelf Life Days Remaining"; Integer)
        {
            Caption = 'Shelf Life Days Remaining';
        }
        field(27; Expired; Boolean)
        {
            Caption = 'Expired';
        }
        field(28; "Short-Dated"; Boolean)
        {
            Caption = 'Short-Dated';
        }
        field(29; "Parent Line No."; Integer)
        {
            Caption = 'Parent Line No.';
        }
        field(30; "Original Count Group Qty."; Decimal)
        {
            Caption = 'Original Count Group Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(31; "Lot Split Line"; Boolean)
        {
            Caption = 'Lot Split Line';
        }
        field(32; "Auto-Created Remainder"; Boolean)
        {
            Caption = 'Auto-Created Remainder';
        }
        field(33; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(34; "Item Exists"; Boolean)
        {
            Caption = 'Item Exists';
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }

        key(Key2; "Document No.", "Item No.", "Lot No.")
        {
        }

        key(Key3; "Document No.", "Parent Line No.")
        {
        }
    }
}