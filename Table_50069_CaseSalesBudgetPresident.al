table 50069 "Case Sales Budget President"
{
    Caption = 'Case Sales Budget President';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            DataClassification = CustomerContent;
        }
        field(2; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            DataClassification = CustomerContent;
        }
        field(3; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
            DataClassification = CustomerContent;
        }
        field(4; "YTD Sales"; Decimal)
        {
            Caption = 'YTD Sales';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(5; "Last Year Sales"; Decimal)
        {
            Caption = 'Last Year Sales';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(6; AmountChange; Decimal)
        {
            Caption = 'Sales $ Change';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(7; PercentChange; Decimal)
        {
            Caption = 'YTD Growth';
            // Store as decimal fraction (e.g., 0.12 = 12%)
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(8; PlannedGrowthPercent2; Decimal)
        {
            Caption = 'Planned Growth';
            // Fraction (e.g., 0.10 = 10%)
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(9; Indicator2; Decimal)
        {
            Caption = 'Variance';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(10; "YTD Budget"; Decimal)
        {
            Caption = 'Total Goal';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(11; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
            DataClassification = CustomerContent;
        }
        field(12; "YTD Costs"; Decimal)
        {
            Caption = 'YTD Costs';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(13; Profit; Decimal)
        {
            Caption = 'GP';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(14; ProfitPercent; Decimal)
        {
            Caption = 'GP %';
            // Fraction (e.g., 0.35 = 35%)
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(15; "Planned Growth Percent"; Decimal)
        {
            Caption = 'Planned Growth %';
            // Fraction (e.g., 0.15 = 15%)
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Customer No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Customer Name", "YTD Sales", "YTD Budget") { }
    }
}
