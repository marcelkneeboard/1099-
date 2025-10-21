table 50003 "Country Registration" //50003
{
    Caption = 'Country Registration';
    DataClassification = ToBeClassified;

    fields
    {
        // --- Primary identity (kept as in NAV) ---
        field(10; "Record ID"; Integer)
        {
            Caption = 'Record ID';
            AutoIncrement = false; // matches typical NAV usage
        }

        // --- Core identification fields ---
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(30; "Country Code"; Code[10])
        {
            Caption = 'Country Code';
            TableRelation = "Country/Region".Code;
        }
        field(40; "Date of Registration"; Date)
        {
            Caption = 'Date of Registration';
        }
        field(50; "Registration Expiration"; Date)
        {
            Caption = 'Registration Expiration';
        }
        field(60; "Registered by"; Text[50])
        {
            Caption = 'Registered by';
        }
        field(70; "Registration No."; Text[50])
        {
            Caption = 'Registration No.';
        }

        // --- Extra header info ---
        field(80; "Expedient No."; Text[50]) { Caption = 'Expedient No.'; }
        field(90; Importer; Text[50]) { Caption = 'Importer'; }
        field(100; Brand; Text[50]) { Caption = 'Brand'; }
        field(110; "Alt Description1"; Text[100]) { Caption = 'Alt Description1'; }
        field(120; "Alt Category"; Text[50]) { Caption = 'Alt Category'; }
        field(130; "Trade Agreement"; Text[50]) { Caption = 'Trade Agreement'; }
        field(140; "Harmonized Code"; Text[50]) { Caption = 'Harmonized Code'; }
        field(150; Status; Text[50]) { Caption = 'Status'; }
        field(160; "Assigned CSR"; Text[30]) { Caption = 'Assigned CSR'; }
        field(170; "Assigned 3rd Party"; Text[50]) { Caption = 'Assigned 3rd Party'; }
        field(180; "Date Assigned"; Date) { Caption = 'Date Assigned'; }
        field(185; Active; Boolean) { Caption = 'Active'; }

        // --- Additional text fields ---
        field(190; Additional1; Text[50]) { Caption = 'Additional1'; }
        field(200; Additional2; Text[50]) { Caption = 'Additional2'; }

        // --- Receipt Nos. 1..10 ---
        field(201; "Receipt No. 1"; Text[50]) { Caption = 'Receipt No. 1'; }
        field(202; "Receipt No. 2"; Text[50]) { Caption = 'Receipt No. 2'; }
        field(203; "Receipt No. 3"; Text[50]) { Caption = 'Receipt No. 3'; }
        field(204; "Receipt No. 4"; Text[50]) { Caption = 'Receipt No. 4'; }
        field(205; "Receipt No. 5"; Text[50]) { Caption = 'Receipt No. 5'; }
        field(206; "Receipt No. 6"; Text[50]) { Caption = 'Receipt No. 6'; }
        field(207; "Receipt No. 7"; Text[50]) { Caption = 'Receipt No. 7'; }
        field(208; "Receipt No. 8"; Text[50]) { Caption = 'Receipt No. 8'; }
        field(209; "Receipt No. 9"; Text[50]) { Caption = 'Receipt No. 9'; }
        field(211; "Receipt No. 10"; Text[50]) { Caption = 'Receipt No. 10'; }

        // --- More additional fields ---
        field(210; Additional3; Text[50]) { Caption = 'Additional3'; }
        field(220; "Item Description"; Text[50]) { Caption = 'Item Description'; }
        field(230; Additional4; Text[50]) { Caption = 'Additional4'; }
        field(240; Additional5; Text[50]) { Caption = 'Additional5'; }
        field(250; Additional6; Text[50]) { Caption = 'Additional6'; }

        field(251; "Need Labels"; Boolean) { Caption = 'Need Labels'; }
        field(252; HTS; Text[50]) { Caption = 'HTS'; }

        field(260; Additional7; Text[50]) { Caption = 'Additional7'; }
        field(270; Additional8; Text[50]) { Caption = 'Additional8'; }
        field(280; "Physical Hard Copy"; Boolean) { Caption = 'Physical Hard Copy'; }

        // NAV had Option here — keep as Option with placeholder members.
        // If you have a known set, replace OptionMembers/Caption with your real values or migrate to an Enum.
        field(281; "Preference Criterion"; Option)
        {
            Caption = 'Preference Criterion';
            OptionMembers = " ","A","B","C","D","E","F","G";
            OptionCaption = ' ,A,B,C,D,E,F,G';
        }

        field(282; Notes; Text[250]) { Caption = 'Notes'; }
        field(283; RanTropicalInsertOnce; Boolean) { Caption = 'RanTropicalInsertOnce'; }
    }

    keys
    {
        // Keep Record ID as clustered PK (as typical in NAV when it exists)
        key(PK; "Record ID")
        {
            Clustered = true;
        }

        // Helpful secondary keys for lookups/filters and subpage links
        key(KeyByCountryRegNo; "Country Code", "Registration No.") { }
        key(KeyByItem; "Item No.") { }
        key(KeyByActive; Active) { }
        key(KeyByRegExp; "Registration Expiration") { }
    }
}
