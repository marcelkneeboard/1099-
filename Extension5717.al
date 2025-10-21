tableextension 50051 "Item Reference Ext" extends "Item Reference" //5717
{
    fields
    {
        // Your custom fields (use an ID range from your extension's license)
        field(70000; "Registration No."; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "DUN-14 No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70002; "Case GTIN"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70003; "Description 3"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70004; "UPC No.- Vendor Stock No."; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(70005; "RW Item GTIN"; Code[50])
        {
            DataClassification = CustomerContent;
        }

        // Do NOT try to change the base “Cross-Reference Type”/“Reference Type” option/enum.
        // If you need your own selection, add your own enum-backed field:
    }
}