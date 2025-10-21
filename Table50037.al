table 50037 "EDI Transaction Header" //50037
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            DataClassification = ToBeClassified;
        }

        field(2; "Direction"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = In,Out;
            OptionCaption = 'In,Out';
        }

        field(5; "Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(6; "Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(10; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(11; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
        }

        field(15; "Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(20; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = ,Pending,Processed,Error;
            OptionCaption = ',Pending,Processed,Error';
        }

        field(21; "Status Detail Message"; Text[240])
        {
            DataClassification = ToBeClassified;
        }

        field(25; "Status Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(26; "Status Time"; Time)
        {
            DataClassification = ToBeClassified;
        }

        field(30; "Source Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","Sales Order","Purchase Order";
            OptionCaption = ' ,Sales Order,Purchase Order';
        }

        field(31; "Source Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(35; "Source Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = ,Customer,Vendor;
            OptionCaption = ',Customer,Vendor';
        }

        field(36; "Source No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(50; "File Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(51; "File"; BLOB)
        {
            DataClassification = ToBeClassified;
        }

        field(52; "File Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = ,XML,TXT,CSV,XLSX;
            OptionCaption = ',XML,TXT,CSV,XLSX';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}