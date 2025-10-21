tableextension 50021 "Cust. Ledger Entry Ext" extends "Cust. Ledger Entry" //21
{
    fields
    {
        field(50000; "CM Your Reference"; Code[35])
        {
            DataClassification = ToBeClassified;
        }

        field(37002000; "Comment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002190; "Deduction Management Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002191; "Deduction Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Writeoff,"Accrual Plan";
            OptionCaption = ' ,Writeoff,Accrual Plan';
        }

        field(37002192; "Original Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002193; "Original Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002194; "Original Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Writeoff,"Accrual Plan";
            OptionCaption = ' ,Writeoff,Accrual Plan';
        }

        field(37002195; "Original Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002196; "Assigned To"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002197; "Unresolved Deduction"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}