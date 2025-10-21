tableextension 50025 "Vendor Ledger Entry Ext" extends "Vendor Ledger Entry" //25
{
    fields
    {
        field(50000; "Vendor Order No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }

        field(37002120; "Accrual Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002685; "Comm. Reference Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
}








