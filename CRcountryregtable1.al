table 50343 "CR Country Reg. Detail" //50005
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Country Code"; Code[10]) { DataClassification = CustomerContent; }
        field(2; "Registration No."; Code[20]) { DataClassification = CustomerContent; }
        field(3; Type; Enum "CR Reg Line Type") { DataClassification = CustomerContent; }
        field(4; "No."; Code[20]) { DataClassification = CustomerContent; Caption = 'No.'; }
        field(5; Description; Text[100]) { DataClassification = CustomerContent; Caption = 'Description'; }
        field(6; "Unit of Measure Code"; Code[10]) { DataClassification = CustomerContent; Caption = 'UOM'; }
        // add other fields you need for the grids
    }

    keys
    {
        key(PK; "Country Code", "Registration No.", Type, "No.") { Clustered = true; }
    }
}