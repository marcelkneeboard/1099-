table 50123 "Sales Shipment Totals / Month"
{
    Caption = 'Sales Shipment Totals / Month';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Totals; Text[50])
        {
            Caption = 'Totals';
            DataClassification = CustomerContent;
        }
        field(2; "Current Month"; Decimal)
        {
            Caption = 'Month''s Subtotal';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(3; "Current Week"; Decimal)
        {
            Caption = 'Current Week';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(4; "Next Week"; Decimal)
        {
            Caption = 'Week 2';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(5; "2 Weeks"; Decimal)
        {
            Caption = 'Week 3';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(6; "3 Weeks"; Decimal)
        {
            Caption = 'Week 4';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(7; "4+ Weeks"; Decimal)
        {
            Caption = 'Week 5+';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; Totals)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Totals, "Current Month", "Current Week", "Next Week") { }
    }
}
