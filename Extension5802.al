tableextension 50802 "Value Entry Ext" extends "Value Entry" //5802
{
    fields
    {
        field(50000; "Expected Cost Fixed"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50001; "Lot No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50002; "PO No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50003; "SO No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50004; "Customer No. From SO"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50005; "Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(37002049; "Sales Amount (FOB)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002050; "Sales Amount (Freight)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002080; "Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002660; "Extra Charge"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002661; "Extra Charge (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002662; "Extra Charge (ACY)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }
}
