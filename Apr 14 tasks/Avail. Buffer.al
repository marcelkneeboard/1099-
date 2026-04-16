table 50103 "NAVT Pick Avail. Buffer"
{
    Caption = 'NAVT Pick Availability Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Session ID"; Integer)
        {
            Caption = 'Session ID';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(3; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(7; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
        }
        field(8; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(9; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(10; "Available Qty."; Decimal)
        {
            Caption = 'Available Qty.';
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(PK; "Session ID", "Entry No.")
        {
            Clustered = true;
        }
    }
}