tableextension 50456 "NAVT Purch Line Ext" extends "Purchase Line"
{
    fields
    {
        field(50120; "NAVT Received Qty."; Decimal)
        {
            Caption = 'Received Qty.';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(50121; "NAVT Receiver User ID"; Code[50])
        {
            Caption = 'Receiver User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(50122; "NAVT Receive Doc No."; Code[50])
        {
            Caption = 'Receive Doc No.';
            DataClassification = CustomerContent;
        }
        field(50123; "NAVT Receive Lot Summary"; Text[250])
        {
            Caption = 'Receive Lot Summary';
            DataClassification = CustomerContent;
        }
        field(50124; "NAVT ASN Qty."; Decimal)
        {
            Caption = 'ASN Qty.';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(50125; "NAVT Receive Status"; Enum "NAVT Receive Status")
        {
            Caption = 'Receive Status';
            DataClassification = CustomerContent;
        }
        field(50126; "NAVT Last Receive Date-Time"; DateTime)
        {
            Caption = 'Last Receive Date-Time';
            DataClassification = CustomerContent;
        }
    }
}