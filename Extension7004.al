tableextension 50704 "Price List Line Ext" extends "Price List Line" //7004
{
    fields
    {
        // Free-text helper (renamed to avoid clashes with any existing Description)
        field(75000; "PL Custom Description"; Text[50])
        {
            DataClassification = CustomerContent; // W01
        }

        // Targeting dimensions (replacement for old Sales Line Discount style targeting)
        field(75010; "PL Item Type"; Option)
        {
            // Item, Item Category, Product Group, <blank>, All Items
            OptionMembers = Item,"Item Category","Product Group",,"All Items";
            OptionCaption = 'Item,Item Category,Product Group,,All Items';
            DataClassification = CustomerContent; // PR3.60
        }
        field(75011; "PL Item Code 1"; Code[20])
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(75012; "PL Item Code 2"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.60
        }

        // Discount behavior fields
        field(75013; "PL Line Discount Type"; Option)
        {
            OptionMembers = Amount,Percent;
            OptionCaption = 'Amount,Percent';
            DataClassification = CustomerContent; // PR3.60
        }
        field(75014; "PL Line Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
        field(75015; "PL Sales Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }
    }
}