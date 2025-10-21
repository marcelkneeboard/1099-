table 50026 "Brand Item Part" //50026
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Brand Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(2; "Brand Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(3; "Current Month"; Decimal) { DataClassification = ToBeClassified; }
        field(4; "CM Filter"; Date) { DataClassification = ToBeClassified; }
        field(5; "YTD"; Decimal) { DataClassification = ToBeClassified; }
        field(6; "YTD Filter"; Date) { DataClassification = ToBeClassified; }
        field(7; "Last Year"; Decimal) { DataClassification = ToBeClassified; }
        field(8; "LY Filter"; Date) { DataClassification = ToBeClassified; }
        field(10; "Customer Filter"; Text[250]) { DataClassification = ToBeClassified; }
        field(11; "Item No."; Code[20]) { DataClassification = ToBeClassified; }
        field(12; "Item Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(13; "User ID"; Code[50]) { DataClassification = ToBeClassified; }
        field(14; "Responsibility Center"; Code[10]) { DataClassification = ToBeClassified; }
        field(15; "Responsibility Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(16; "Responsibility Center Filter"; Text[250]) { DataClassification = ToBeClassified; }
        field(17; "Customer No."; Code[20]) { DataClassification = ToBeClassified; }
        field(18; "Customer Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(19; "Current Month Sales"; Decimal) { DataClassification = ToBeClassified; }
        field(20; "YTD Sales"; Decimal) { DataClassification = ToBeClassified; }
        field(21; "Last Year Sales"; Decimal) { DataClassification = ToBeClassified; }
        field(22; "Last Year Total Qty"; Decimal) { DataClassification = ToBeClassified; }
        field(23; "Last Year Total Sales"; Decimal) { DataClassification = ToBeClassified; }
        field(24; "LTY Filter"; Date) { DataClassification = ToBeClassified; }
        field(25; "Qty Visible"; Boolean) { DataClassification = ToBeClassified; }
        field(26; "Sales Visible"; Boolean) { DataClassification = ToBeClassified; }
        field(27; "Salesperson Code"; Code[20]) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Brand Code", "Item No.", "Customer No.")
        {
            Clustered = true;
        }
    }
}