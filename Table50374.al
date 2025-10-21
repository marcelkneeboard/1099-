table 50374 "Order Off Invoice Allowance" //50374
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Option)
        {
            OptionMembers = Normal,Contract;
            DataClassification = CustomerContent;
        }
        field(2; "Document No."; Code[20]) { DataClassification = CustomerContent; }
        field(3; "Allowance Code"; Code[10]) { DataClassification = CustomerContent; }
        field(4; "Description"; Text[30]) { DataClassification = CustomerContent; }
        field(5; "Grant Allowance"; Boolean) { DataClassification = CustomerContent; }
        field(50000; "Allowace Amount"; Decimal) { DataClassification = CustomerContent; }
    }
}