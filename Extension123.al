tableextension 50123 "W01 Purch Inv Line Ext" extends "Purch. Inv. Line" //123
{
    fields
    {
        // --- Keep ONLY custom fields. Do NOT redefine base fields. ---
        // (Removed duplicates previously flagged: 53000 "Buy-from Vendor Name", 58000 "Order No.",
        //  and 99000750/751/752/754/755/759 routing & production fields.)

        field(50050; "Master Category"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50051; "Category"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50052; "Sub Category"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50053; "Sales Channel"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50054; "Format Packaging"; Code[20])
        {
            DataClassification = CustomerContent;
        }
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
        field(52050; "Pickup Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(52051; "Pickup Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(54000; "Payment Reference"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(58010; "Document Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(11028620; "Transport Cost Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }

        // --- 37,002,xxx custom pricing/accruals ---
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
        field(37002122; "Acc. Incl. in Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002123; "Acc. Excl. from Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002124; "Accrual Amount (Cost)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002125; "Accrual Plan Type"; Option)
        {
            // (Sales, Purchase)
            OptionMembers = Sales,Purchase;
            DataClassification = CustomerContent;
        }
        field(37002126; "Accrual Source No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002127; "Accrual Source Doc. Type"; Option)
        {
            // (None, Shipment, Receipt, Invoice, Credit Memo)
            OptionMembers = "None","Shipment","Receipt","Invoice","Credit Memo";
            DataClassification = CustomerContent;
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

        // --- Brand/Commodity extras ---
        field(37002662; "Brand"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(37002685; "Commodity Manifest No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002686; "Commodity Manifest Line No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(37002687; "Commodity Received Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(37002688; "Comm. Payment Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002690; "Commodity Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002693; "Commodity P.O. Type"; Option)
        {
            // ( , Producer, Hauler, Broker)
            OptionMembers = " ",Producer,Hauler,Broker;
            DataClassification = CustomerContent;
        }
        field(37002694; "Producer Zone Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002695; "Commodity Rejected"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37002696; "Commodity Item No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002697; "Rejection Action"; Option)
        {
            // ( , Withhold Payment)
            OptionMembers = " ","Withhold Payment";
            DataClassification = CustomerContent;
        }
    }
}