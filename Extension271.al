tableextension 50271 "W01 Bank Acc. Ledg. Entry Ext" extends "Bank Account Ledger Entry" //Bank Account Ledger Entry
{
    fields
    {
        field(50000; "Bank Date"; Date)
        {
            DataClassification = CustomerContent;
        }
    }
}