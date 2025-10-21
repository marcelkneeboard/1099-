table 50565 "CR Country Registration" //50005
{
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Record ID"; Integer) { AutoIncrement = true; }
        field(20; Active; Boolean) { }
        field(30; "Country Code"; Code[10]) { }
        field(40; "Date of Registration"; Date) { }
        field(50; "Registration Expiration"; Date) { }
        field(60; "Registered by"; Text[50]) { }
        field(70; "Registration No."; Text[50]) { }

        // Receipts 1..10 (as in your NAV page)
        field(201; "Receipt No. 1"; Text[50]) { }
        field(202; "Receipt No. 2"; Text[50]) { }
        field(203; "Receipt No. 3"; Text[50]) { }
        field(204; "Receipt No. 4"; Text[50]) { }
        field(205; "Receipt No. 5"; Text[50]) { }
        field(206; "Receipt No. 6"; Text[50]) { }
        field(207; "Receipt No. 7"; Text[50]) { }
        field(208; "Receipt No. 8"; Text[50]) { }
        field(209; "Receipt No. 9"; Text[50]) { }
        field(211; "Receipt No. 10"; Text[50]) { }

        field(281; "Preference Criterion"; Option) { OptionMembers = " ","A","B","C","D","E","F","G"; }
        field(130; "Trade Agreement"; Text[50]) { }
        field(251; "Need Labels"; Boolean) { }
    }

    keys
    {
        key(PK; "Record ID") { Clustered = true; }
    }
}