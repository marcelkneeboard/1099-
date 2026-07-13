table 50697 "NAVT Pick Line"
{
    Caption = 'NAVT Pick Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[50])
        {
            Caption = 'Document No.';
            TableRelation = "NAVT Pick Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
        }
        field(4; "Sales Line No."; Integer)
        {
            Caption = 'Sales Line No.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(6; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(7; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(9; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
        }
        field(10; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Order Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Qty. to Pick"; Decimal)
        {
            Caption = 'Qty. to Pick';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Qty. Picked"; Decimal)
        {
            Caption = 'Qty. Picked';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Available Qty."; Decimal)
        {
            Caption = 'Available Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(15; Selected; Boolean)
        {
            Caption = 'Selected';
        }
        field(16; "Validation Message"; Text[250])
        {
            Caption = 'Validation Message';
        }
        field(17; Status; Enum "NAVT Pick Status")
        {
            Caption = 'Status';
        }
        field(18; "Picked By User ID"; Code[50])
        {
            Caption = 'Picked By User ID';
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
        field(21; "Original Qty. to Pick"; Decimal)
        {
            Caption = 'Original Qty. to Pick';
            DecimalPlaces = 0 : 5;
        }
        field(22; "Lot Split Line"; Boolean)
        {
            Caption = 'Lot Split Line';
        }
        field(23; "Lot Summary"; Text[250])
        {
            Caption = 'Lot Summary';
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
        field(28; "Expected Item No."; Code[20])
        {
            Caption = 'Expected Item No.';
        }
        field(29; Alert; Text[250])
        {
            Caption = 'Alert';
        }
        field(30; "Auto-Created Remainder"; Boolean)
        {
            Caption = 'Auto-Created Remainder';
        }
        field(31; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(32; "Customer Shelf Life Days"; Integer)
        {
            Caption = 'Customer Shelf Life Days';
        }
        field(33; "Days Upon Shipment"; Integer)
        {
            Caption = 'Days Upon Shipment';
        }
        field(34; "Manager Override Required"; Boolean)
        {
            Caption = 'Manager Override Required';
        }
        field(35; "Manager Override Approved"; Boolean)
        {
            Caption = 'Manager Override Approved';
        }
        field(36; "Manager Override By"; Code[50])
        {
            Caption = 'Manager Override By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(37; "Manager Override Date-Time"; DateTime)
        {
            Caption = 'Manager Override Date-Time';
        }
        field(38; "Manager Override Reason"; Text[250])
        {
            Caption = 'Manager Override Reason';
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }

        key(Key2; "Sales Order No.", "Sales Line No.")
        {
        }

        key(Key3; "Document No.", "Sales Line No.", "Parent Line No.")
        {
        }
    }
}