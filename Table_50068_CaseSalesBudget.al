table 50068 "Case Sales Budget"
{
    Caption = 'Case Sales Budget';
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
        field(3; "YTD Sales"; Decimal)
        {
            Caption = 'YTD Sales';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(4; "YTD Budget"; Decimal)
        {
            Caption = 'YTD Budget';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(5; AmountChange; Decimal)
        {
            Caption = 'Sales $ Change';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(6; PercentChange; Decimal)
        {
            Caption = '% Change';
            DecimalPlaces = 0 : 5; // store as e.g. 0.12345 = 12.345%
            DataClassification = CustomerContent;
        }
        field(7; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
            DataClassification = CustomerContent;
        }
        field(8; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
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