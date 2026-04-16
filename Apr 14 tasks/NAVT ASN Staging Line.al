table 50122 "NAVT ASN Staging Line"
{
    Caption = 'NAVT ASN Staging Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "ASN No."; Code[50])
        {
            Caption = 'ASN No.';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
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
        }
        field(6; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
    }

    keys
    {
        key(PK; "ASN No.", "Entry No.")
        {
            Clustered = true;
        }

        key(Key2; "Purchase Order No.", "Purchase Line No.")
        {
        }
    }
}