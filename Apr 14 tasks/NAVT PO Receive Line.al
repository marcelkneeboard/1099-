table 50121 "NAVT PO Receive Line"
{
    Caption = 'NAVT PO Receive Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[50])
        {
            Caption = 'Document No.';
            TableRelation = "NAVT PO Receive Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
        }
        field(4; "Purchase Line No."; Integer)
        {
            Caption = 'Purchase Line No.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(6; "Expected Item No."; Code[20])
        {
            Caption = 'Expected Item No.';
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(9; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(10; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'PO Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Qty. to Receive"; Decimal)
        {
            Caption = 'Qty. to Receive';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Qty. Received"; Decimal)
        {
            Caption = 'Qty. Received';
            DecimalPlaces = 0 : 5;
        }
        field(14; "ASN Expected Qty."; Decimal)
        {
            Caption = 'ASN Expected Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(15; "ASN Match"; Boolean)
        {
            Caption = 'ASN Match';
        }
        field(16; Alert; Text[250])
        {
            Caption = 'Alert';
        }
        field(17; Status; Enum "NAVT Receive Status")
        {
            Caption = 'Status';
        }
        field(18; "Received By User ID"; Code[50])
        {
            Caption = 'Received By User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(19; "Last Updated Date-Time"; DateTime)
        {
            Caption = 'Last Updated Date-Time';
        }
        field(20; "Parent Line No."; Integer)
        {
            Caption = 'Parent Line No.';
        }
        field(21; "Original Qty. to Receive"; Decimal)
        {
            Caption = 'Original Qty. to Receive';
            DecimalPlaces = 0 : 5;
        }
        field(22; "Lot Split Line"; Boolean)
        {
            Caption = 'Lot Split Line';
        }
        field(23; "Auto-Created Remainder"; Boolean)
        {
            Caption = 'Auto-Created Remainder';
        }
        field(24; "Lot Expiration Date"; Date)
        {
            Caption = 'Lot Expiration Date';
        }
        field(25; "Shelf Life Days Remaining"; Integer)
        {
            Caption = 'Shelf Life Days Remaining';
        }
        field(26; Expired; Boolean)
        {
            Caption = 'Expired';
        }
        field(27; "Short-Dated"; Boolean)
        {
            Caption = 'Short-Dated';
        }
        field(28; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(29; "Lot Summary"; Text[250])
        {
            Caption = 'Lot Summary';
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }

        key(Key2; "Purchase Order No.", "Purchase Line No.")
        {
        }

        key(Key3; "Document No.", "Purchase Line No.", "Parent Line No.")
        {
        }
    }
}