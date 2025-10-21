tableextension 50121 "Purch Rcpt Line Ext" extends "Purch. Rcpt. Line" //121
{
    fields
    {
        field(50000; "Rejected Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Vendor Guar. Shelf Life"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50050; "Master Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50051; "Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50052; "Sub Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50053; "Sales Channel"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50054; "Format Packaging"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50055; "Date Filter"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50056; "User ID"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50060; "Ordered Qty."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50070; "Actual Weight LB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(51003; "Calculated Layers"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(51004; "Calculated Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52000; "Cubic"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52001; "Case Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52002; "Case Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52005; "Cubic Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52006; "Case Net Weight Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52007; "Case Gross Weight Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52030; "Expiration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(52050; "Pickup Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(52051; "Pickup Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(58000; "Lot No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(58500; "Average Shelf Life"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(58501; "Customer Guar. Shelf Life"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(58502; "Remaining Vendor Shelf Life"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002000; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002021; "Creation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002085; "Qty. Invoiced (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002124; "Accrual Amount (Cost)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002660; "Receiving Reason Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002661; "Farm"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(37002662; "Brand"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(37002664; "Country/Region of Origin Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002700; "Label Unit of Measure Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }
}