tableextension 50037 "Sales Line Ext" extends "Sales Line" //37
{
    fields
    {
        // 50000+
        field(50000; "Date/Time Created"; DateTime) { DataClassification = ToBeClassified; }
        field(50001; "Created By"; Code[50]) { DataClassification = ToBeClassified; }
        field(50002; "Create PO"; Boolean) { DataClassification = ToBeClassified; }
        field(50005; "Region Code"; Code[20]) { DataClassification = ToBeClassified; }

        field(50050; "Master Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50051; "Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50052; "Sub Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50053; "Sales Channel"; Code[20]) { DataClassification = ToBeClassified; }
        field(50054; "Format Packaging"; Code[20]) { DataClassification = ToBeClassified; }
        field(50055; "Hazmat Items"; Boolean) { DataClassification = ToBeClassified; }
        field(50056; "Production Date"; Date) { DataClassification = ToBeClassified; }
        field(50057; "Frozen"; Boolean) { DataClassification = ToBeClassified; }

        field(50060; "Purch. Order Line Exists"; Boolean) { DataClassification = ToBeClassified; }
        field(50061; "Purch. Rcpt. Line Exists"; Boolean) { DataClassification = ToBeClassified; }

        field(50065; "Promo Code"; Code[50]) { DataClassification = ToBeClassified; }
        field(50066; "Promo Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(50067; "Promo Discount"; Decimal) { DataClassification = ToBeClassified; }
        field(50078; "Promo Discount Percent"; Decimal)
        {
            DecimalPlaces = 0 : 5;
        }

        // Promo Discount Type ( ,Percentage,Amount)
        field(50068; "Promo Discount Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Percentage,Amount;
            OptionCaption = ',Percentage,Amount';
        }

        field(50070; "Promo Date"; Date) { DataClassification = ToBeClassified; }
        field(50080; "Country/Region Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(50090; "Country Reg. Error"; Text[80]) { DataClassification = ToBeClassified; }

        field(51000; "Case Count/Pack"; Integer) { DataClassification = ToBeClassified; }
        field(51001; "Cases Per Layer"; Integer) { DataClassification = ToBeClassified; }
        field(51002; "Cases Per Pallet"; Integer) { DataClassification = ToBeClassified; }
        field(51003; "Calculated Layers"; Decimal) { DataClassification = ToBeClassified; }
        field(51004; "Calculated Pallets"; Decimal) { DataClassification = ToBeClassified; }
        field(51005; "Brand"; Text[30]) { DataClassification = ToBeClassified; }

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
        field(52016; "Line Discount Description"; Text[50]) { DataClassification = ToBeClassified; }
        field(52017; "Description US"; Text[50]) { DataClassification = ToBeClassified; }
        field(52018; "Registration No."; Text[50]) { DataClassification = ToBeClassified; }
        field(52019; "DUN-14 No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52020; "Case GTIN"; Text[50]) { DataClassification = ToBeClassified; }
        field(52021; "Description 3"; Text[50]) { DataClassification = ToBeClassified; }
        field(52022; "UPC No.- Vendor Stock No."; Code[50]) { DataClassification = ToBeClassified; }
        field(52023; "Manufacturer"; Text[50]) { DataClassification = ToBeClassified; }
        field(52024; "Customer PO No."; Code[50]) { DataClassification = ToBeClassified; }
        field(52028; "Item Production Date"; Date) { DataClassification = ToBeClassified; }
        field(52029; "Net Weight Asia"; Decimal) { DataClassification = ToBeClassified; }
        field(52030; "Number of Units"; Decimal) { DataClassification = ToBeClassified; }
        field(52040; "Net Weight Override"; Boolean) { DataClassification = ToBeClassified; }
        field(52041; "Net Weight Manual"; Decimal) { DataClassification = ToBeClassified; }
        field(52042; "Gross Weight Manual"; Decimal) { DataClassification = ToBeClassified; }
        field(52045; "Case Qty Random Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(52046; "Pallet Occupancy"; Decimal) { DataClassification = ToBeClassified; }
        field(52047; "AMS Plant No."; Code[100]) { DataClassification = ToBeClassified; }
        field(52048; "AMS Commodity"; Code[50]) { DataClassification = ToBeClassified; }
        field(52049; "Lead Time Comparison Date"; Date) { DataClassification = ToBeClassified; }
        field(52050; "Customer Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52051; "Cust. Spec. Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52052; "AMS Certificate"; Boolean) { DataClassification = ToBeClassified; }
        field(52060; "Expiration Date"; Date) { DataClassification = ToBeClassified; }
        field(52061; "Within Expiry Period"; Boolean) { DataClassification = ToBeClassified; }
        field(52070; "Harmonized Code"; Text[50]) { DataClassification = ToBeClassified; }
        field(52080; "Qty Change Reason Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(52090; "Unit Price Net"; Decimal) { DataClassification = ToBeClassified; }

        // Manufacturer Plant ( ,POG1,POG3a,POG3b,POG4abc,POG5)
        field(52100; "Manufacturer Plant"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,POG1,POG3a,POG3b,POG4abc,POG5;
            OptionCaption = ',POG1,POG3a,POG3b,POG4abc,POG5';
        }

        field(52110; "Vendor No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52120; "User ID - PO Link Delete"; Code[50]) { DataClassification = ToBeClassified; }
        field(52130; "Shipment Method Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(52140; "Salesperson Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(52150; "External Document No."; Code[35]) { DataClassification = ToBeClassified; }
        field(52160; "Auto Lot Used"; Boolean) { DataClassification = ToBeClassified; }
        field(52161; "Auto Lot New Line"; Boolean) { DataClassification = ToBeClassified; }
        field(52170; "Salesperson by Date"; Code[20]) { DataClassification = ToBeClassified; }
        field(52180; "EDI Unit Price"; Decimal) { DataClassification = ToBeClassified; }
        field(52190; "EDI Lot Qty Applied"; Decimal) { DataClassification = ToBeClassified; }

        field(11028580; "Settlement"; Boolean) { DataClassification = ToBeClassified; }
        field(14142120; "Whse. Qty. to Receive"; Decimal) { DataClassification = ToBeClassified; }
        field(14142121; "Whse. Qty. to Receive (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002000; "Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002001; "Writeoff"; Boolean) { DataClassification = ToBeClassified; }

        // Writeoff Responsibility ( ,Company,Vendor)
        field(37002002; "Writeoff Responsibility"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Company,Vendor;
            OptionCaption = ',Company,Vendor';
        }

        field(37002003; "Bypass Credit Check"; Boolean) { DataClassification = ToBeClassified; }
        field(37002004; "Allow Quantity Change"; Boolean) { DataClassification = ToBeClassified; }
        field(37002015; "Supply Chain Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002020; "Lot No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002021; "Lot Freshness Preference"; Integer) { DataClassification = ToBeClassified; }

        // Freshness Calc. Method ( ,Days To Fresh,Best If Used By,Sell By)
        field(37002022; "Freshness Calc. Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Days_To_Fresh,Best_If_Used_By,Sell_By;
            OptionCaption = ',Days To Fresh,Best If Used By,Sell By';
        }

        field(37002023; "Oldest Accept. Freshness Date"; Date) { DataClassification = ToBeClassified; }
        field(37002040; "Invoice at Shipped Price"; Boolean) { DataClassification = ToBeClassified; }
        field(37002041; "Price ID"; Integer) { DataClassification = ToBeClassified; }
        field(37002042; "Off-Invoice Allowance Code"; Code[10]) { DataClassification = ToBeClassified; }

        // Line Discount Type (Percent,Amount,Unit Amount)
        field(37002045; "Line Discount Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Percent,Amount,Unit_Amount;
            OptionCaption = 'Percent,Amount,Unit Amount';
        }

        field(37002046; "Line Discount Unit Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(37002049; "FOB Pricing"; Boolean) { DataClassification = ToBeClassified; }
        field(37002050; "Unit Price (FOB)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002051; "Unit Price (Freight)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002052; "Line Amount (Freight)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002053; "Freight Entered by User"; Boolean) { DataClassification = ToBeClassified; }
        field(37002060; "Delivery Route No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002061; "Delivery Stop No."; Code[20]) { DataClassification = ToBeClassified; }

        field(37002080; "Alt. Qty. Transaction No."; Integer) { DataClassification = ToBeClassified; }
        field(37002081; "Quantity (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002082; "Qty. to Ship (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002083; "Qty. Shipped (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002084; "Qty. to Invoice (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002085; "Qty. Invoiced (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002086; "Return Qty. to Receive (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002087; "Return Qty. Received (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002088; "Alt. Qty. Update Required"; Boolean) { DataClassification = ToBeClassified; }
        field(37002093; "Net Weight to Ship"; Decimal) { DataClassification = ToBeClassified; }
        field(37002094; "Amount to Ship (LCY)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002120; "Promo/Rebate Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002121; "Commission Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002122; "Acc. Incl. in Price (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002123; "Acc. Excl. from Price (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002124; "Accrual Amount (Price)"; Decimal) { DataClassification = ToBeClassified; }

        // Accrual Plan Type (Sales,Purchase)
        field(37002127; "Accrual Plan Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Sales,Purchase;
            OptionCaption = 'Sales,Purchase';
        }

        field(37002128; "Accrual Source No."; Code[20]) { DataClassification = ToBeClassified; }

        // Accrual Source Doc. Type (None,Shipment,Receipt,Invoice,Credit Memo)
        field(37002129; "Accrual Source Doc. Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = None,Shipment,Receipt,Invoice,Credit_Memo;
            OptionCaption = 'None,Shipment,Receipt,Invoice,Credit Memo';
        }

        field(37002130; "Accrual Source Doc. No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002131; "Accrual Source Doc. Line No."; Integer) { DataClassification = ToBeClassified; }
        field(37002132; "Scheduled Accrual No."; Code[10]) { DataClassification = ToBeClassified; }

        field(37002460; "Qty. on Prod. Order (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002560; "Container Line No."; Integer) { DataClassification = ToBeClassified; }
        field(37002561; "Qty. to Ship/Recv. (Cont.)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002660; "Comment"; Text[30]) { DataClassification = ToBeClassified; }
        field(37002661; "Receipt Date"; Date) { DataClassification = ToBeClassified; }
        field(37002662; "Country/Region of Origin Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(37002700; "Label Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(37002760; "Staged Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002761; "Sales Sample"; Boolean) { DataClassification = ToBeClassified; }
        field(37002762; "Contract No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002763; "Outstanding Qty. (Contract)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002764; "Outstanding Qty. (Cont. Line)"; Decimal) { DataClassification = ToBeClassified; }
    }
}