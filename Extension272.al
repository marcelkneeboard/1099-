tableextension 50272 "W01 Check Ledger Entry Ext" extends "Check Ledger Entry" //272
{
    fields
    {
        field(50000; "Bank Date"; Date)
        {
            DataClassification = CustomerContent;
        }
    }
}