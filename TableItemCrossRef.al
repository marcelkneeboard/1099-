table 50050 "Item Cross Reference (Custom)" //50050
{
    Caption = 'Item Cross Reference (Custom)';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20]) { DataClassification = CustomerContent; }
        field(2; "Variant Code"; Code[10]) { DataClassification = CustomerContent; }
        field(3; "Unit of Measure"; Code[10]) { DataClassification = CustomerContent; }
        field(4; "Cross-Reference Type"; Option)
        {
            OptionMembers = ,Customer,Vendor,"Bar Code";
            OptionCaption = ' ,Customer,Vendor,Bar Code';
            DataClassification = CustomerContent;
        }
        field(5; "Cross-Reference Type No."; Code[30]) { DataClassification = CustomerContent; }
        field(6; "Cross-Reference No."; Code[20]) { DataClassification = CustomerContent; }
        field(7; "Description"; Text[50]) { DataClassification = CustomerContent; }
        field(8; "Discontinue Bar Code"; Boolean) { DataClassification = CustomerContent; }

        field(50000; "Registration No."; Text[50]) { DataClassification = CustomerContent; }
        field(50001; "DUN-14 No."; Code[20]) { DataClassification = CustomerContent; }
        field(50002; "Case GTIN"; Text[50]) { DataClassification = CustomerContent; }
        field(50003; "Description 3"; Text[50]) { DataClassification = CustomerContent; }
        field(50004; "UPC No.- Vendor Stock No."; Code[50]) { DataClassification = CustomerContent; }
        field(50005; "RW Item GTIN"; Code[50]) { DataClassification = CustomerContent; }
    }

    keys
    {
        key(PK; "Item No.", "Variant Code", "Unit of Measure", "Cross-Reference Type", "Cross-Reference Type No.", "Cross-Reference No.")
        {
            Clustered = true;
        }
    }
}