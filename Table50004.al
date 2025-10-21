table 50004 "Sales Line Brand Factbox" //50004
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Quote,Order,Invoice,Credit_Memo,Blanket_Order,Return_Order,Standing_Order;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Standing Order';
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Brand"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Total Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Total Cases"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Total Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Total Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Total Cubic"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Total Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Total Number of Units"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Document Type", "Document No.")
        {
            Clustered = true;
        }
    }
}