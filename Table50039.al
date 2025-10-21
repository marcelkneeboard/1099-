table 50039 "Sales Line History" //50039
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Quote,Order,Invoice,Credit_Memo,Blanket_Order,Return_Order,Standing_Order,OrderCopy;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Standing Order,OrderCopy';
        }
        field(2; "Sell-to Customer No."; Code[20]) { DataClassification = ToBeClassified; }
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
        field(7; "Location Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(8; "Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(10; "Shipment Date"; Date) { DataClassification = ToBeClassified; }
        field(11; "Description"; Text[50]) { DataClassification = ToBeClassified; }
        field(12; "Description 2"; Text[50]) { DataClassification = ToBeClassified; }
        field(13; "Unit of Measure"; Text[10]) { DataClassification = ToBeClassified; }
        field(15; "Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(16; "Outstanding Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(17; "Qty. to Invoice"; Decimal) { DataClassification = ToBeClassified; }
        field(18; "Qty. to Ship"; Decimal) { DataClassification = ToBeClassified; }
        field(22; "Unit Price"; Decimal) { DataClassification = ToBeClassified; }
        field(23; "Unit Cost (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(25; "VAT %"; Decimal) { DataClassification = ToBeClassified; }
        field(27; "Line Discount %"; Decimal) { DataClassification = ToBeClassified; }
        field(28; "Line Discount Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(29; "Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(30; "Amount Including VAT"; Decimal) { DataClassification = ToBeClassified; }
        field(32; "Allow Invoice Disc."; Boolean) { DataClassification = ToBeClassified; }
        field(34; "Gross Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(35; "Net Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(36; "Units per Parcel"; Decimal) { DataClassification = ToBeClassified; }
        field(37; "Unit Volume"; Decimal) { DataClassification = ToBeClassified; }
        field(38; "Appl.-to Item Entry"; Integer) { DataClassification = ToBeClassified; }
        field(40; "Shortcut Dimension 1 Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(41; "Shortcut Dimension 2 Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(42; "Customer Price Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(45; "Job No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52; "Work Type Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(56; "Recalculate Invoice Disc."; Boolean) { DataClassification = ToBeClassified; }
        field(57; "Outstanding Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(58; "Qty. Shipped Not Invoiced"; Decimal) { DataClassification = ToBeClassified; }
        field(59; "Shipped Not Invoiced"; Decimal) { DataClassification = ToBeClassified; }
        field(60; "Quantity Shipped"; Decimal) { DataClassification = ToBeClassified; }
        field(61; "Quantity Invoiced"; Decimal) { DataClassification = ToBeClassified; }
        field(63; "Shipment No."; Code[20]) { DataClassification = ToBeClassified; }
        field(64; "Shipment Line No."; Integer) { DataClassification = ToBeClassified; }
        field(67; "Profit %"; Decimal) { DataClassification = ToBeClassified; }
        field(68; "Bill-to Customer No."; Code[20]) { DataClassification = ToBeClassified; }
        field(69; "Inv. Discount Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(71; "Purchase Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(72; "Purch. Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(73; "Drop Shipment"; Boolean) { DataClassification = ToBeClassified; }

        field(74; "Gen. Bus. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(75; "Gen. Prod. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }

        field(77; "VAT Calculation Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Normal_VAT,Reverse_Charge_VAT,Full_VAT,Sales_Tax;
            OptionCaption = 'Normal VAT,Reverse Charge VAT,Full VAT,Sales Tax';
        }

        field(78; "Transaction Type"; Code[10]) { DataClassification = ToBeClassified; }
        field(79; "Transport Method"; Code[10]) { DataClassification = ToBeClassified; }
        field(80; "Attached to Line No."; Integer) { DataClassification = ToBeClassified; }
        field(81; "Exit Point"; Code[10]) { DataClassification = ToBeClassified; }
        field(82; "Area"; Code[10]) { DataClassification = ToBeClassified; }
        field(83; "Transaction Specification"; Code[10]) { DataClassification = ToBeClassified; }
        field(84; "Tax Category"; Code[10]) { DataClassification = ToBeClassified; }
        field(85; "Tax Area Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(86; "Tax Liable"; Boolean) { DataClassification = ToBeClassified; }
        field(87; "Tax Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(88; "VAT Clause Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(89; "VAT Bus. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(90; "VAT Prod. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(91; "Currency Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(92; "Outstanding Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(93; "Shipped Not Invoiced (LCY)"; Decimal) { DataClassification = ToBeClassified; }

        field(95; "Reserved Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(96; "Reserve"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Never,Optional,Always;
            OptionCaption = 'Never,Optional,Always';
        }

        field(97; "Blanket Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(98; "Blanket Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(99; "VAT Base Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(100; "Unit Cost"; Decimal) { DataClassification = ToBeClassified; }
        field(101; "System-Created Entry"; Boolean) { DataClassification = ToBeClassified; }
        field(103; "Line Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(104; "VAT Difference"; Decimal) { DataClassification = ToBeClassified; }
        field(105; "Inv. Disc. Amount to Invoice"; Decimal) { DataClassification = ToBeClassified; }
        field(106; "VAT Identifier"; Code[10]) { DataClassification = ToBeClassified; }

        field(107; "IC Partner Ref. Type"; Option)
        {
            DataClassification = ToBeClassified;
            // ( ,G/L Account,Item,,,Charge (Item),Cross Reference,Common Item No.)
            OptionMembers = Blank,GL_Account,Item,Blank2,Blank3,Charge_Item,Cross_Reference,Common_Item_No;
            OptionCaption = ',G/L Account,Item,,,Charge (Item),Cross Reference,Common Item No.';
        }
        field(108; "IC Partner Reference"; Code[20]) { DataClassification = ToBeClassified; }
        field(109; "Prepayment %"; Decimal) { DataClassification = ToBeClassified; }
        field(110; "Prepmt. Line Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(111; "Prepmt. Amt. Inv."; Decimal) { DataClassification = ToBeClassified; }
        field(112; "Prepmt. Amt. Incl. VAT"; Decimal) { DataClassification = ToBeClassified; }
        field(113; "Prepayment Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(114; "Prepmt. VAT Base Amt."; Decimal) { DataClassification = ToBeClassified; }
        field(115; "Prepayment VAT %"; Decimal) { DataClassification = ToBeClassified; }

        field(116; "Prepmt. VAT Calc. Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Normal_VAT,Reverse_Charge_VAT,Full_VAT,Sales_Tax;
            OptionCaption = 'Normal VAT,Reverse Charge VAT,Full VAT,Sales Tax';
        }

        field(117; "Prepayment VAT Identifier"; Code[10]) { DataClassification = ToBeClassified; }
        field(118; "Prepayment Tax Area Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(119; "Prepayment Tax Liable"; Boolean) { DataClassification = ToBeClassified; }
        field(120; "Prepayment Tax Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(121; "Prepmt Amt to Deduct"; Decimal) { DataClassification = ToBeClassified; }
        field(122; "Prepmt Amt Deducted"; Decimal) { DataClassification = ToBeClassified; }
        field(123; "Prepayment Line"; Boolean) { DataClassification = ToBeClassified; }
        field(124; "Prepmt. Amount Inv. Incl. VAT"; Decimal) { DataClassification = ToBeClassified; }
        field(129; "Prepmt. Amount Inv. (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(130; "IC Partner Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(132; "Prepmt. VAT Amount Inv. (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(135; "Prepayment VAT Difference"; Decimal) { DataClassification = ToBeClassified; }
        field(136; "Prepmt VAT Diff. to Deduct"; Decimal) { DataClassification = ToBeClassified; }
        field(137; "Prepmt VAT Diff. Deducted"; Decimal) { DataClassification = ToBeClassified; }

        field(480; "Dimension Set ID"; Integer) { DataClassification = ToBeClassified; }

        field(900; "Qty. to Assemble to Order"; Decimal) { DataClassification = ToBeClassified; }
        field(901; "Qty. to Asm. to Order (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(902; "ATO Whse. Outstanding Qty."; Decimal) { DataClassification = ToBeClassified; }
        field(903; "ATO Whse. Outstd. Qty. (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(1001; "Job Task No."; Code[20]) { DataClassification = ToBeClassified; }
        field(1002; "Job Contract Entry No."; Integer) { DataClassification = ToBeClassified; }

        field(1300; "Posting Date"; Date) { DataClassification = ToBeClassified; }

        field(1700; "Deferral Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(1702; "Returns Deferral Start Date"; Date) { DataClassification = ToBeClassified; }

        field(5402; "Variant Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5403; "Bin Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(5404; "Qty. per Unit of Measure"; Decimal) { DataClassification = ToBeClassified; }
        field(5405; "Planned"; Boolean) { DataClassification = ToBeClassified; }
        field(5407; "Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5415; "Quantity (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5416; "Outstanding Qty. (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5417; "Qty. to Invoice (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5418; "Qty. to Ship (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5458; "Qty. Shipped Not Invd. (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5460; "Qty. Shipped (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5461; "Qty. Invoiced (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5495; "Reserved Qty. (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(5600; "FA Posting Date"; Date) { DataClassification = ToBeClassified; }
        field(5602; "Depreciation Book Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5605; "Depr. until FA Posting Date"; Boolean) { DataClassification = ToBeClassified; }
        field(5612; "Duplicate in Depreciation Book"; Code[10]) { DataClassification = ToBeClassified; }
        field(5613; "Use Duplication List"; Boolean) { DataClassification = ToBeClassified; }

        field(5700; "Responsibility Center"; Code[10]) { DataClassification = ToBeClassified; }
        field(5701; "Out-of-Stock Substitution"; Boolean) { DataClassification = ToBeClassified; }
        field(5702; "Substitution Available"; Boolean) { DataClassification = ToBeClassified; }
        field(5703; "Originally Ordered No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5704; "Originally Ordered Var. Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5705; "Cross-Reference No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5706; "Unit of Measure (Cross Ref.)"; Code[10]) { DataClassification = ToBeClassified; }

        field(5707; "Cross-Reference Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Customer,Vendor,Bar_Code;
            OptionCaption = ',Customer,Vendor,Bar Code';
        }

        field(5708; "Cross-Reference Type No."; Code[30]) { DataClassification = ToBeClassified; }
        field(5709; "Item Category Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5710; "Nonstock"; Boolean) { DataClassification = ToBeClassified; }
        field(5711; "Purchasing Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5712; "Product Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5713; "Special Order"; Boolean) { DataClassification = ToBeClassified; }
        field(5714; "Special Order Purchase No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5715; "Special Order Purch. Line No."; Integer) { DataClassification = ToBeClassified; }
        field(5749; "Whse. Outstanding Qty."; Decimal) { DataClassification = ToBeClassified; }
        field(5750; "Whse. Outstanding Qty. (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5752; "Completely Shipped"; Boolean) { DataClassification = ToBeClassified; }

        field(5790; "Requested Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5791; "Promised Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5792; "Shipping Time"; DateFormula) { DataClassification = ToBeClassified; }
        field(5793; "Outbound Whse. Handling Time"; DateFormula) { DataClassification = ToBeClassified; }
        field(5794; "Planned Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5795; "Planned Shipment Date"; Date) { DataClassification = ToBeClassified; }

        field(5800; "Allow Item Charge Assignment"; Boolean) { DataClassification = ToBeClassified; }
        field(5801; "Qty. to Assign"; Decimal) { DataClassification = ToBeClassified; }
        field(5802; "Qty. Assigned"; Decimal) { DataClassification = ToBeClassified; }
        field(5803; "Return Qty. to Receive"; Decimal) { DataClassification = ToBeClassified; }
        field(5804; "Return Qty. to Receive (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5805; "Return Qty. Rcd. Not Invd."; Decimal) { DataClassification = ToBeClassified; }
        field(5806; "Ret. Qty. Rcd. Not Invd.(Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5807; "Return Rcd. Not Invd."; Decimal) { DataClassification = ToBeClassified; }
        field(5808; "Return Rcd. Not Invd. (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(5809; "Return Qty. Received"; Decimal) { DataClassification = ToBeClassified; }
        field(5810; "Return Qty. Received (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5811; "Appl.-from Item Entry"; Integer) { DataClassification = ToBeClassified; }

        field(5909; "BOM Item No."; Code[20]) { DataClassification = ToBeClassified; }

        field(6600; "Return Receipt No."; Code[20]) { DataClassification = ToBeClassified; }
        field(6601; "Return Receipt Line No."; Integer) { DataClassification = ToBeClassified; }
        field(6608; "Return Reason Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(7001; "Allow Line Disc."; Boolean) { DataClassification = ToBeClassified; }
        field(7002; "Customer Disc. Group"; Code[20]) { DataClassification = ToBeClassified; }

        field(10000; "Package Tracking No."; Text[30]) { DataClassification = ToBeClassified; }
        field(50000; "Date/Time Created"; DateTime) { DataClassification = ToBeClassified; }
        field(50001; "Created By"; Code[50]) { DataClassification = ToBeClassified; }
        field(50002; "Create PO"; Boolean) { DataClassification = ToBeClassified; }
        field(50075; "PO Posting Date"; Date) { DataClassification = ToBeClassified; }
        field(50085; "PO Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(50086; "Remaining Customer Shelf Life"; Code[10]) { DataClassification = ToBeClassified; }

        field(51000; "Case Count/Pack"; Integer) { DataClassification = ToBeClassified; }
        field(51001; "Cases Per Layer"; Integer) { DataClassification = ToBeClassified; }
        field(51002; "Cases Per Pallet"; Integer) { DataClassification = ToBeClassified; }
        field(51003; "Calculated Layers"; Decimal) { DataClassification = ToBeClassified; }
        field(51004; "Calculated Pallets"; Decimal) { DataClassification = ToBeClassified; }
        field(51005; "Brand"; Text[30]) { DataClassification = ToBeClassified; }
        field(51006; "SO Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(51007; "Pack Size"; Text[50]) { DataClassification = ToBeClassified; }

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
        field(52050; "Customer Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52051; "Remaining Vendor Shelf Life"; Code[10]) { DataClassification = ToBeClassified; }
        field(52060; "Expiration Date"; Date) { DataClassification = ToBeClassified; }
        field(52070; "Harmonized Code"; Text[50]) { DataClassification = ToBeClassified; }
        field(52080; "Qty Change Reason Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(52090; "Unit Price Net"; Decimal) { DataClassification = ToBeClassified; }

        field(52100; "Manufacturer Plant"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,POG1,POG3a,POG3b,POG4abc,POG5;
            OptionCaption = ',POG1,POG3a,POG3b,POG4abc,POG5';
        }
        field(52110; "Vendor No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52111; "Vendor Item No."; Code[50]) { DataClassification = ToBeClassified; }
        field(52112; "PO Qty. Ordered"; Decimal) { DataClassification = ToBeClassified; }
        field(52113; "PO Qty. Received"; Decimal) { DataClassification = ToBeClassified; }
        field(52120; "User ID - PO Link Delete"; Code[50]) { DataClassification = ToBeClassified; }
        field(52130; "Shipment Method Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(52140; "Salesperson Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(52150; "External Document No."; Code[35]) { DataClassification = ToBeClassified; }
        field(52160; "Auto Lot Used"; Boolean) { DataClassification = ToBeClassified; }
        field(52161; "Auto Lot New Line"; Boolean) { DataClassification = ToBeClassified; }
        field(52170; "Salesperson by Date"; Code[20]) { DataClassification = ToBeClassified; }
        field(52180; "EDI Unit Price"; Decimal) { DataClassification = ToBeClassified; }
        field(52190; "EDI Lot Qty Applied"; Decimal) { DataClassification = ToBeClassified; }

        field(53071; "Purch. Rcpt. No."; Code[20]) { DataClassification = ToBeClassified; }
        field(53072; "Purch. Rcpt. Line No."; Integer) { DataClassification = ToBeClassified; }

        field(58501; "Vendor Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }

        field(11028580; "Settlement"; Boolean) { DataClassification = ToBeClassified; }

        field(14142120; "Whse. Qty. to Receive"; Decimal) { DataClassification = ToBeClassified; }
        field(14142121; "Whse. Qty. to Receive (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002000; "Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002001; "Writeoff"; Boolean) { DataClassification = ToBeClassified; }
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
        field(37002127; "Accrual Plan Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Sales,Purchase;
            OptionCaption = 'Sales,Purchase';
        }
        field(37002128; "Accrual Source No."; Code[20]) { DataClassification = ToBeClassified; }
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

    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}