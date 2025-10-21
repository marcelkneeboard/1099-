table 50029 "Country Registration Detail" //50029
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Country Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(2; "Registration No."; Text[50]) { DataClassification = ToBeClassified; }

        field(3; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Item,Customer;
            OptionCaption = 'Item,Customer';
        }

        field(4; "No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5; "Select"; Boolean) { DataClassification = ToBeClassified; }
        field(10; "Record ID"; Integer) { DataClassification = ToBeClassified; }
        field(100; "Pack Size"; Text[50]) { DataClassification = ToBeClassified; }
        field(101; "Blocked"; Boolean) { DataClassification = ToBeClassified; }
        field(102; "Blocked Reason Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(110; "AMS Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(111; "ASIA Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(112; "Costa Rica Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(113; "State Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(114; "Meat Establishment"; Code[20]) { DataClassification = ToBeClassified; }
        field(115; "Description"; Text[50]) { DataClassification = ToBeClassified; }
        field(116; "HTS Code"; Text[50]) { DataClassification = ToBeClassified; }
        field(117; "Titular"; Boolean) { DataClassification = ToBeClassified; }
        field(118; "Registration Expiration"; Date) { DataClassification = ToBeClassified; }
        field(119; "Trade Agreement"; Text[50]) { DataClassification = ToBeClassified; }
        field(120; "Harmonized Code"; Text[50]) { DataClassification = ToBeClassified; }

        field(121; "Preference Criterion"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,A,B,C,CA,E,IL;
            OptionCaption = ',A,B,C,CA,E,IL';
        }

        field(122; "Receipt No. 1"; Text[50]) { DataClassification = ToBeClassified; }
        field(123; "Receipt No. 2"; Text[50]) { DataClassification = ToBeClassified; }
        field(124; "Receipt No. 3"; Text[50]) { DataClassification = ToBeClassified; }
        field(125; "Receipt No. 4"; Text[50]) { DataClassification = ToBeClassified; }
        field(126; "Receipt No. 5"; Text[50]) { DataClassification = ToBeClassified; }
        field(127; "Receipt No. 6"; Text[50]) { DataClassification = ToBeClassified; }
        field(128; "Receipt No. 7"; Text[50]) { DataClassification = ToBeClassified; }
        field(129; "Receipt No. 8"; Text[50]) { DataClassification = ToBeClassified; }
        field(130; "Receipt No. 9"; Text[50]) { DataClassification = ToBeClassified; }
        field(131; "Receipt No. 10"; Text[50]) { DataClassification = ToBeClassified; }

        field(150; "Brand Code"; Code[20]) { DataClassification = ToBeClassified; }

        field(151; "Receipt No."; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Receipt_No_1,Receipt_No_2,Receipt_No_3,Receipt_No_4,Receipt_No_5,Receipt_No_6,Receipt_No_7,Receipt_No_8,Receipt_No_9,Receipt_No_10;
            OptionCaption = ',Receipt No. 1,Receipt No. 2,Receipt No. 3,Receipt No. 4,Receipt No. 5,Receipt No. 6,Receipt No. 7,Receipt No. 8,Receipt No. 9,Receipt No. 10';
        }
    }

    keys
    {
        key(PK; "Country Code", "Registration No.", "Type", "No.")
        {
            Clustered = true;
        }
    }
}