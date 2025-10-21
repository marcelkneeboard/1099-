tableextension 50139 "Purchase Line Ext" extends "Purchase Line" //39
{
    fields
    {
        // ---- Custom fields (>= 50000). Standard 99,000,xxx fields are intentionally excluded to avoid duplicates ----

        field(50000; "Rejected Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(50050; "Master Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50051; "Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50052; "Sub Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50053; "Sales Channel"; Code[20]) { DataClassification = ToBeClassified; }
        field(50054; "Format Packaging"; Code[20]) { DataClassification = ToBeClassified; }
        field(50060; "Ordered Qty."; Decimal) { DataClassification = ToBeClassified; }
        field(50070; "Actual Weight LB"; Decimal) { DataClassification = ToBeClassified; }

        field(51000; "Case Count/Pack"; Integer) { DataClassification = ToBeClassified; }
        field(51001; "Cases Per Layer"; Integer) { DataClassification = ToBeClassified; }
        field(51002; "Cases Per Pallet"; Integer) { DataClassification = ToBeClassified; }
        field(51003; "Calculated Layers"; Decimal) { DataClassification = ToBeClassified; }
        field(51004; "Calculated Pallets"; Decimal) { DataClassification = ToBeClassified; }

        field(52000; "Cubic"; Decimal) { DataClassification = ToBeClassified; }
        field(52001; "Case Net Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(52002; "Case Gross Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(52003; "Cubic By Brand"; Decimal) { DataClassification = ToBeClassified; }
        field(52004; "Cubic Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52005; "Cubic Line Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52006; "Case Net Weight Line Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52007; "Case Gross Weight Line Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52008; "Case Net Weight Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52009; "Case Gross Weight Total"; Decimal) { DataClassification = ToBeClassified; }
        field(52010; "Case Net Weight By Brand"; Decimal) { DataClassification = ToBeClassified; }
        field(52011; "Case Gross Weight By Brand"; Decimal) { DataClassification = ToBeClassified; }
        field(52012; "Total Pallets By Brand"; Decimal) { DataClassification = ToBeClassified; }
        field(52013; "Total Pallets"; Decimal) { DataClassification = ToBeClassified; }
        field(52014; "Total Cases"; Decimal) { DataClassification = ToBeClassified; }
        field(52015; "Total Cases By Brand"; Decimal) { DataClassification = ToBeClassified; }
        field(52020; "Sell-to Customer Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(52030; "Expiration Date"; Date) { DataClassification = ToBeClassified; }
        field(52040; "Vendor Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52041; "EDI Line Updated"; Boolean) { DataClassification = ToBeClassified; }
        field(52045; "Sell-to Customer No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52046; "SO Shipment Date"; Date) { DataClassification = ToBeClassified; }
        field(52047; "Customer Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52050; "Pickup Date"; Date) { DataClassification = ToBeClassified; }
        field(52051; "Pickup Time"; Time) { DataClassification = ToBeClassified; }
        field(52060; "EDI Qty Accepted"; Decimal) { DataClassification = ToBeClassified; }
        field(52070; "SO Qty to Ship"; Decimal) { DataClassification = ToBeClassified; }
        field(52072; "Remaining Vendor Shelf Life"; Code[20]) { DataClassification = ToBeClassified; }

        field(11028620; "Transport Cost Entry No"; Integer) { DataClassification = ToBeClassified; }

        field(14142120; "Whse. Qty. to Receive"; Decimal) { DataClassification = ToBeClassified; }
        field(14142121; "Whse. Qty. to Receive (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002000; "Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002004; "Allow Quantity Change"; Boolean) { DataClassification = ToBeClassified; }
        field(37002015; "Supply Chain Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002020; "Lot No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002021; "Creation Date"; Date) { DataClassification = ToBeClassified; }
        field(37002026; "Supplier Lot No."; Code[20]) { DataClassification = ToBeClassified; }

        field(37002080; "Alt. Qty. Transaction No."; Integer) { DataClassification = ToBeClassified; }
        field(37002081; "Quantity (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002082; "Qty. to Receive (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002083; "Qty. Received (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002084; "Qty. to Invoice (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002085; "Qty. Invoiced (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002086; "Return Qty. to Ship (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002087; "Return Qty. Shipped (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002088; "Alt. Qty. Update Required"; Boolean) { DataClassification = ToBeClassified; }

        field(37002120; "Promo/Rebate Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002121; "Commission Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002122; "Acc. Incl. in Cost (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002123; "Acc. Excl. from Cost (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002124; "Accrual Amount (Cost)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002125; "Accrual Plan Type"; Option)
        {
            OptionMembers = Sales,Purchase;
            DataClassification = ToBeClassified;
        }
        field(37002126; "Accrual Source No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002127; "Accrual Source Doc. Type"; Option)
        {
            OptionMembers = None,Shipment,Receipt,Invoice,"Credit Memo";
            DataClassification = ToBeClassified;
        }
        field(37002128; "Accrual Source Doc. No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002129; "Accrual Source Doc. Line No."; Integer) { DataClassification = ToBeClassified; }
        field(37002130; "Scheduled Accrual No."; Code[10]) { DataClassification = ToBeClassified; }

        field(37002561; "Qty. to Ship/Recv. (Cont.)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002660; "Receiving Reason Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002661; "Farm"; Text[30]) { DataClassification = ToBeClassified; }
        field(37002662; "Brand"; Text[30]) { DataClassification = ToBeClassified; }
        field(37002663; "Extra Charge"; Decimal) { DataClassification = ToBeClassified; }
        field(37002664; "Country/Region of Origin Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002685; "Commodity Manifest No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002686; "Commodity Manifest Line No."; Integer) { DataClassification = ToBeClassified; }
        field(37002687; "Commodity Received Date"; Date) { DataClassification = ToBeClassified; }
        field(37002688; "Comm. Payment Class Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002689; "Commodity Cost Calculated"; Boolean) { DataClassification = ToBeClassified; }
        field(37002690; "Commodity Unit Cost"; Decimal) { DataClassification = ToBeClassified; }
        field(37002691; "Commodity Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(37002692; "Commodity Received Lot No."; Code[20]) { DataClassification = ToBeClassified; }

        field(37002693; "Commodity P.O. Type"; Option)
        {
            OptionMembers = Blank,Producer,Hauler,Broker;
            OptionCaption = ',Producer,Hauler,Broker';
            DataClassification = ToBeClassified;
        }

        field(37002694; "Producer Zone Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(37002695; "Commodity Rejected"; Boolean) { DataClassification = ToBeClassified; }

        field(37002697; "Rejection Action"; Option)
        {
            OptionMembers = Blank,Withhold_Payment;
            OptionCaption = ',Withhold Payment';
            DataClassification = ToBeClassified;
        }

        field(37002696; "Commodity Item No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002698; "Blended Comm. Unit Cost"; Decimal) { DataClassification = ToBeClassified; }

        field(37002700; "Label Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(37002760; "Staged Quantity"; Decimal) { DataClassification = ToBeClassified; }

        field(37002800; "Work Order No."; Code[20]) { DataClassification = ToBeClassified; }

        field(37002801; "Maintenance Entry Type"; Option)
        {
            OptionMembers = Blank,Stock,Nonstock,Contract;
            OptionCaption = ',Stock,Nonstock,Contract';
            DataClassification = ToBeClassified;
        }

        field(37002802; "Maintenance Trade Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002803; "Hours"; Decimal) { DataClassification = ToBeClassified; }
        field(37002804; "Part No."; Code[20]) { DataClassification = ToBeClassified; }
    }
}