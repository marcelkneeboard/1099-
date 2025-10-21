table 50040 "Sales Line History Lot Enabled" //50040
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

        field(3; "Document No."; Code[20]) { DataClassification = ToBeClassified; }
        field(4; "Line No."; Integer) { DataClassification = ToBeClassified; }

        field(5; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            // ( ,G/L Account,Item,Resource,Fixed Asset,Charge (Item),,,Container,Accrual Plan)
            OptionMembers = Blank,GL_Account,Item,Resource,Fixed_Asset,Charge_Item,Blank2,Blank3,Container,Accrual_Plan;
            OptionCaption = ',G/L Account,Item,Resource,Fixed Asset,Charge (Item),,,Container,Accrual Plan';
        }

        field(6; "No."; Code[20]) { DataClassification = ToBeClassified; }
        field(99; "Lot No."; Code[20]) { DataClassification = ToBeClassified; }
        field(100; "Expiration Date"; Date) { DataClassification = ToBeClassified; }
        field(5402; "Variant Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5415; "Quantity (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5714; "Special Order Purchase No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5715; "Special Order Purch. Line No."; Integer) { DataClassification = ToBeClassified; }
        field(53071; "Purch. Rcpt. No."; Code[20]) { DataClassification = ToBeClassified; }
        field(53072; "Purch. Rcpt. Line No."; Integer) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.", "Lot No.")
        {
            Clustered = true;
        }
    }
}