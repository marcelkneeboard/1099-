table 50456 "Sales Off-Inv. Allow. Line"
{
    Caption = 'Sales Off-Invoice Allowance Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Allowance Code"; Code[10]) { Caption = 'Allowance Code'; }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order";
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
        }
        field(20; "Document No."; Code[20]) { Caption = 'Document No.'; }

        field(3; "Sales Type"; Option)
        {
            Caption = 'Sales Type';
            OptionMembers = Customer,"Customer Price Group","All Customers";
            OptionCaption = 'Customer,Customer Price Group,All Customers';
        }
        field(4; "Sales Code"; Code[20]) { Caption = 'Sales Code'; }

        field(5; "Basis"; Option)
        {
            Caption = 'Basis';
            OptionMembers = "Per Unit","Per Case","Per Order","Per Document","Per Weight","Per Amount";
            OptionCaption = 'Per Unit,Per Case,Per Order,Per Document,Per Weight,Per Amount';
        }
        field(6; "Method"; Option)
        {
            Caption = 'Method';
            OptionMembers = "Fixed Amount",Percent;
            OptionCaption = 'Fixed Amount,Percent';
        }
        field(7; Amount; Decimal) { Caption = 'Amount'; DecimalPlaces = 0 : 5; }
        field(8; "Starting Date"; Date) { Caption = 'Starting Date'; }
        field(9; "Ending Date"; Date) { Caption = 'Ending Date'; }
        field(10; "Minimum Quantity"; Decimal) { Caption = 'Minimum Quantity'; DecimalPlaces = 0 : 5; }
        field(11; "Tax Excludes Allowance"; Boolean) { Caption = 'Tax Excludes Allowance'; }
        field(12; "G/L Account"; Code[20]) { Caption = 'G/L Account'; TableRelation = "G/L Account"."No."; }
        field(13; "Unit of Measure Code"; Code[10]) { Caption = 'Unit of Measure Code'; TableRelation = "Unit of Measure".Code; }

        field(14; Description; Text[100]) { Caption = 'Description'; }
        field(15; "Grant Allowance"; Boolean) { Caption = 'Grant Allowance'; }
        field(16; "Allowance Amount"; Decimal) { Caption = 'Allowance Amount'; DecimalPlaces = 0 : 5; }

        field(100; Allowance; Decimal) { Caption = 'Allowance'; DecimalPlaces = 0 : 5; }
        field(50000; "Brand Filter"; Text[250]) { Caption = 'Brand Filter'; }
    }

    keys
    {
        key(PK; "Document Type", "Document No.", "Allowance Code", "Unit of Measure Code", "Starting Date")
        {
            Clustered = true;
        }
        key(Key2; "Ending Date") { }
        key(Key3; "Basis", "Method") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Allowance Code", Description, "Sales Type", "Sales Code", "Unit of Measure Code") { }
    }
}