tableextension 50081 "Gen. Journal Line Ext" extends "Gen. Journal Line" //81
{
    fields
    {
        field(50000; "Description 2"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "Quickbooks Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(37002120; "Accrual Plan Type"; Option)
        {
            // From your spec: (Sales, Purchase)
            OptionMembers = " ",Sales,Purchase;
            DataClassification = ToBeClassified;
        }

        field(37002121; "Accrual Entry Type"; Option)
        {
            // Filled in (common pattern): blank, Amount, Percent
            OptionMembers = " ",Amount,Percent;
            DataClassification = ToBeClassified;
        }

        field(37002122; "Accrual Bal. Acc. Type"; Option)
        {
            // Filled in (standard BC account types)
            OptionMembers = " ","G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
            DataClassification = ToBeClassified;
        }

        field(37002123; "Accrual Bal. Acc. No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002124; "Accrual Source No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002125; "Accrual Source Doc. Type"; Option)
        {
            // From your spec: (None, Shipment, Receipt, Invoice, Credit Memo)
            OptionMembers = " ",Shipment,Receipt,Invoice,"Credit Memo";
            DataClassification = ToBeClassified;
        }

        field(37002126; "Accrual Source Doc. No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002127; "Accrual Source Doc. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002128; "Accrual Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002129; "Scheduled Accrual No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002190; "Deduction Management Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002191; "Deduction Type"; Option)
        {
            // From your spec: ( , Writeoff, Accrual Plan)
            OptionMembers = " ",Writeoff,"Accrual Plan";
            DataClassification = ToBeClassified;
        }

        field(37002192; "Original Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002193; "Original Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002196; "Assigned To"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002685; "Comm. Reference Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
}







