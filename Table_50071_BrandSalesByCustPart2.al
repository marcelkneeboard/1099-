table 50071 "Brand Sales By Cust Part2"
{
    Caption = 'Brand Sales By Cust Part2';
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
        field(3; "Brand Code"; Code[30])
        {
            Caption = 'Brand Code';
            DataClassification = CustomerContent;
        }
        field(4; YTD; Decimal)
        {
            Caption = 'YTD';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(5; "Last Year"; Decimal)
        {
            Caption = 'Last Year';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(6; AmountChange; Decimal)
        {
            Caption = 'Qty Change';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(7; PercentChange; Decimal)
        {
            Caption = '% Change';
            // Store as fraction (e.g., 0.12 = 12%)
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(8; LTY; Decimal)
        {
            Caption = 'LYTQ';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(9; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
            DataClassification = CustomerContent;
        }
        field(10; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Customer No.", "Brand Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Customer Name", "Brand Code", YTD, "Last Year") { }
    }
}