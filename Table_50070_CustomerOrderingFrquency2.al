table 50070 "Customer Ordering Frquency 2"
{
    Caption = 'Customer Ordering Frquency 2';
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
        field(3; "Customer Order Frequency"; Decimal)
        {
            Caption = 'Customer Order Frequency';
            // e.g., orders per week or avg. days between orders (your choice); store as decimal
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(4; LastInvoiceDate; Date)
        {
            Caption = 'Last Invoice Date';
            DataClassification = CustomerContent;
        }
        field(5; LastInvoiceAmount; Decimal)
        {
            Caption = 'Last Invoice Amount';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(6; LastInvoiceNo; Code[20])
        {
            Caption = 'Last Invoice No.';
            DataClassification = CustomerContent;
        }
        field(7; "SO Exists"; Boolean)
        {
            Caption = 'SO Exists';
            DataClassification = CustomerContent;
        }
        field(8; YTD; Decimal)
        {
            Caption = 'YTD by Brand';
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
        key(PK; "Customer No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Customer Name", "Customer Order Frequency", LastInvoiceDate) { }
    }
}