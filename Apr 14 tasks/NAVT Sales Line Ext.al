tableextension 50117 "NAVT Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50100; "NAVT Picked Qty."; Decimal)
        {
            Caption = 'Picked Qty.';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(50101; "NAVT Picking Status"; Enum "NAVT Pick Status")
        {
            Caption = 'Picking Status';
            DataClassification = CustomerContent;
        }
        field(50102; "NAVT Picker User ID"; Code[50])
        {
            Caption = 'Picker User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(50103; "NAVT Current Pick No."; Code[50])
        {
            Caption = 'Current Pick No.';
            DataClassification = CustomerContent;
        }
        field(50104; "NAVT Pick Lot No."; Code[50])
        {
            Caption = 'Pick Lot No.';
            DataClassification = CustomerContent;
        }
    }
}