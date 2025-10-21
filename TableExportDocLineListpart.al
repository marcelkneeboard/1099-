table 50054 "Export Document Line"
{
    Caption = 'Export Document Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20]) { Caption = 'Document No.'; TableRelation = "Export Document Header"."Document No."; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Item No."; Code[20]) { Caption = 'Item No.'; TableRelation = Item."No."; }
        field(4; Description; Text[100]) { Caption = 'Description'; }
        field(5; Quantity; Decimal) { Caption = 'Quantity'; DecimalPlaces = 0 : 5; }
    }

    keys
    {
        key(PK; "Document No.", "Line No.") { Clustered = true; }
    }
}