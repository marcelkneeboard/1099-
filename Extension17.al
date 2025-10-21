tableextension 50017 "GLEntry Ext" extends "G/L Entry" //17
{
    fields
    {
        field(50000; "Description 2"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "Quickbooks Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(50002; "Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(50003; "Vendor Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(50004; "Customer-Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
}