tableextension 50380 "Detailed Vendor Ledg. Entry" extends "Detailed Vendor Ledg. Entry" //380
{
    fields
    {
        field(50000; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
        }

        field(50001; "Vendor Cr. Memo No."; Code[35])
        {
            DataClassification = CustomerContent;
        }
    }
}