tableextension 50125 "W01 Purch Cr Memo Line Ext" extends "Purch. Cr. Memo Line" //125
{
    fields
    {
        // ---- Custom fields only ----

        field(50060; "Ordered Qty."; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(51000; "Case Count/Pack"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(51001; "Cases Per Layer"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(51002; "Cases Per Pallet"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(51003; "Calculated Layers"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(51004; "Calculated Pallets"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(52000; "Cubic"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52001; "Case Net Weight"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52002; "Case Gross Weight"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52003; "Cubic By Brand"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52004; "Cubic Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52005; "Cubic Line Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52006; "Case Net Weight Line Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52007; "Case Gross Weight Line Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52010; "Case Net Weight By Brand"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52011; "Case Gross Weight By Brand"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52012; "Total Pallets By Brand"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52013; "Total Pallets"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52014; "Total Cases"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52015; "Total Cases By Brand"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002000; "Original Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002120; "Promo/Rebate Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002124; "Accrual Amount (Cost)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002125; "Accrual Plan Type"; Option)
        {
            DataClassification = CustomerContent;
            // From your earlier specs
            OptionMembers = " ",Sales,Purchase;
            OptionCaption = ' ,Sales,Purchase';
        }
        field(37002126; "Accrual Source No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002127; "Accrual Source Doc. Type"; Option)
        {
            DataClassification = CustomerContent;
            // From your earlier specs
            OptionMembers = " ",Shipment,Receipt,Invoice,"Credit Memo";
            OptionCaption = ' ,Shipment,Receipt,Invoice,Credit Memo';
        }
        field(37002128; "Accrual Source Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002129; "Accrual Source Doc. Line No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(37002130; "Scheduled Accrual No."; Code[10])
        {
            DataClassification = CustomerContent;
        }

        field(37002662; "Brand"; Text[30])
        {
            DataClassification = CustomerContent;
        }
    }
}