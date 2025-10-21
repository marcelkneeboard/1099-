table 50025 "Export Document Lines" //50025
{
    DataClassification = ToBeClassified;

    fields
    {
        field(2; "Sell-to Customer No."; Code[20]) { DataClassification = ToBeClassified; }
        field(3; "Document No."; Code[20]) { DataClassification = ToBeClassified; }
        field(4; "Line No."; Integer) { DataClassification = ToBeClassified; }

        field(5; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            // Your list: ( ,G/L Account,Item,Resource,Fixed Asset,Charge (Item),,,Container,Accrual Plan)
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
        field(22; "Unit Price"; Decimal) { DataClassification = ToBeClassified; }
        field(23; "Unit Cost (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(25; "VAT %"; Decimal) { DataClassification = ToBeClassified; }
        field(27; "Line Discount %"; Decimal) { DataClassification = ToBeClassified; }
        field(32; "Allow Invoice Disc."; Boolean) { DataClassification = ToBeClassified; }
        field(34; "Gross Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(35; "Net Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(36; "Units per Parcel"; Decimal) { DataClassification = ToBeClassified; }
        field(37; "Unit Volume"; Decimal) { DataClassification = ToBeClassified; }
        field(38; "Appl.-to Item Entry"; Integer) { DataClassification = ToBeClassified; }
        field(39; "Item Shpt. Entry No."; Integer) { DataClassification = ToBeClassified; }
        field(40; "Shortcut Dimension 1 Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(41; "Shortcut Dimension 2 Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(42; "Customer Price Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(45; "Job No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52; "Work Type Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(58; "Qty. Shipped Not Invoiced"; Decimal) { DataClassification = ToBeClassified; }
        field(61; "Quantity Invoiced"; Decimal) { DataClassification = ToBeClassified; }
        field(65; "Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(66; "Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(68; "Bill-to Customer No."; Code[20]) { DataClassification = ToBeClassified; }
        field(71; "Purchase Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(72; "Purch. Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(73; "Drop Shipment"; Boolean) { DataClassification = ToBeClassified; }

        field(74; "Gen. Bus. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(75; "Gen. Prod. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }

        field(77; "VAT Calculation Type"; Option)
        {
            DataClassification = ToBeClassified;
            // Your list: (Normal VAT,Reverse Charge VAT,Full VAT,Sales Tax)
            OptionMembers = Normal_VAT,Reverse_Charge_VAT,Full_VAT,Sales_Tax;
            OptionCaption = 'Normal VAT,Reverse Charge VAT,Full VAT,Sales Tax';
        }

        field(78; "Transaction Type"; Code[10]) { DataClassification = ToBeClassified; }
        field(79; "Transport Method"; Code[10]) { DataClassification = ToBeClassified; }
        field(80; "Attached to Line No."; Integer) { DataClassification = ToBeClassified; }
        field(81; "Exit Point"; Code[10]) { DataClassification = ToBeClassified; }
        field(82; "Area"; Code[10]) { DataClassification = ToBeClassified; }
        field(83; "Transaction Specification"; Code[10]) { DataClassification = ToBeClassified; }
        field(85; "Tax Area Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(86; "Tax Liable"; Boolean) { DataClassification = ToBeClassified; }
        field(87; "Tax Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(89; "VAT Bus. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(90; "VAT Prod. Posting Group"; Code[10]) { DataClassification = ToBeClassified; }
        field(91; "Currency Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(97; "Blanket Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(98; "Blanket Order Line No."; Integer) { DataClassification = ToBeClassified; }
        field(99; "VAT Base Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(100; "Unit Cost"; Decimal) { DataClassification = ToBeClassified; }
        field(131; "Posting Date"; Date) { DataClassification = ToBeClassified; }
        field(480; "Dimension Set ID"; Integer) { DataClassification = ToBeClassified; }
        field(826; "Authorized for Credit Card"; Boolean) { DataClassification = ToBeClassified; }
        field(1001; "Job Task No."; Code[20]) { DataClassification = ToBeClassified; }
        field(1002; "Job Contract Entry No."; Integer) { DataClassification = ToBeClassified; }
        field(5402; "Variant Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5403; "Bin Code"; Code[20]) { DataClassification = ToBeClassified; }
        field(5404; "Qty. per Unit of Measure"; Decimal) { DataClassification = ToBeClassified; }
        field(5407; "Unit of Measure Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5415; "Quantity (Base)"; Decimal) { DataClassification = ToBeClassified; }
        field(5461; "Qty. Invoiced (Base)"; Decimal) { DataClassification = ToBeClassified; }

        field(5600; "FA Posting Date"; Date) { DataClassification = ToBeClassified; }
        field(5602; "Depreciation Book Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5605; "Depr. until FA Posting Date"; Boolean) { DataClassification = ToBeClassified; }
        field(5612; "Duplicate in Depreciation Book"; Code[10]) { DataClassification = ToBeClassified; }
        field(5613; "Use Duplication List"; Boolean) { DataClassification = ToBeClassified; }

        field(5700; "Responsibility Center"; Code[10]) { DataClassification = ToBeClassified; }
        field(5705; "Cross-Reference No."; Code[20]) { DataClassification = ToBeClassified; }
        field(5706; "Unit of Measure (Cross Ref.)"; Code[10]) { DataClassification = ToBeClassified; }

        field(5707; "Cross-Reference Type"; Option)
        {
            DataClassification = ToBeClassified;
            // Your list: ( ,Customer,Vendor,Bar Code)
            OptionMembers = Blank,Customer,Vendor,Bar_Code;
            OptionCaption = ',Customer,Vendor,Bar Code';
        }

        field(5708; "Cross-Reference Type No."; Code[30]) { DataClassification = ToBeClassified; }
        field(5709; "Item Category Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5710; "Nonstock"; Boolean) { DataClassification = ToBeClassified; }
        field(5711; "Purchasing Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(5712; "Product Group Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(5790; "Requested Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5791; "Promised Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5792; "Shipping Time"; DateFormula) { DataClassification = ToBeClassified; }
        field(5793; "Outbound Whse. Handling Time"; DateFormula) { DataClassification = ToBeClassified; }
        field(5794; "Planned Delivery Date"; Date) { DataClassification = ToBeClassified; }
        field(5795; "Planned Shipment Date"; Date) { DataClassification = ToBeClassified; }
        field(5811; "Appl.-from Item Entry"; Integer) { DataClassification = ToBeClassified; }
        field(5812; "Item Charge Base Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(5817; "Correction"; Boolean) { DataClassification = ToBeClassified; }
        field(6608; "Return Reason Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(7001; "Allow Line Disc."; Boolean) { DataClassification = ToBeClassified; }
        field(7002; "Customer Disc. Group"; Code[20]) { DataClassification = ToBeClassified; }
        field(10000; "Package Tracking No."; Text[30]) { DataClassification = ToBeClassified; }
        field(50000; "Date/Time Created"; DateTime) { DataClassification = ToBeClassified; }
        field(50001; "Created By"; Code[50]) { DataClassification = ToBeClassified; }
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
        field(52018; "Registration No."; Text[50]) { DataClassification = ToBeClassified; }
        field(52019; "DUN-14 No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52020; "Case GTIN"; Text[50]) { DataClassification = ToBeClassified; }
        field(52021; "Description 3"; Text[50]) { DataClassification = ToBeClassified; }
        field(52022; "UPC No.- Vendor Stock No."; Code[50]) { DataClassification = ToBeClassified; }
        field(52023; "Manufacturer"; Text[50]) { DataClassification = ToBeClassified; }
        field(52024; "Customer PO No."; Code[50]) { DataClassification = ToBeClassified; }
        field(52025; "Special Order"; Boolean) { DataClassification = ToBeClassified; }
        field(52026; "Special Order Purchase No."; Code[20]) { DataClassification = ToBeClassified; }
        field(52027; "Special Order Purch. Line No."; Integer) { DataClassification = ToBeClassified; }
        field(52028; "Item Production Date"; Date) { DataClassification = ToBeClassified; }
        field(52029; "Net Weight Asia"; Decimal) { DataClassification = ToBeClassified; }
        field(52030; "Number of Units"; Decimal) { DataClassification = ToBeClassified; }
        field(52040; "Net Weight Override"; Boolean) { DataClassification = ToBeClassified; }
        field(52050; "Customer Gaur. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(52060; "Expiration Date"; Date) { DataClassification = ToBeClassified; }
        field(52070; "Harmonized Code"; Text[50]) { DataClassification = ToBeClassified; }
        field(52090; "Unit Price Net"; Decimal) { DataClassification = ToBeClassified; }

        field(55000; "HACCP Category Code"; Option)
        {
            DataClassification = ToBeClassified;
            // Your list:  (,03b,03C,03D,03E,03F,03G,03H,03I)
            OptionMembers = Blank,_03b,_03C,_03D,_03E,_03F,_03G,_03H,_03I;
            OptionCaption = ',03b,03C,03D,03E,03F,03G,03H,03I';
        }

        field(55001; "Species"; Code[30]) { DataClassification = ToBeClassified; }
        field(55002; "Maturity Less Then 30 Months"; Boolean) { DataClassification = ToBeClassified; }
        field(55003; "Frozen Shelf Stable"; Boolean) { DataClassification = ToBeClassified; }

        field(55004; "Type Of Packages in Lot"; Option)
        {
            DataClassification = ToBeClassified;
            // Your list: ( ,BX,CS,CT,CX,DR,MB,PK,PO,BG,BI,BJ,CA,COM,JR,PAL,PL,PU,SW,TB,TN,TU,TY,VA,VP)
            OptionMembers = Blank,BX,CS,CT,CX,DR,MB,PK,PO,BG,BI,BJ,CA,COM,JR,PAL,PL,PU,SW,TB,TN,TU,TY,VA,VP;
            OptionCaption = ',BX,CS,CT,CX,DR,MB,PK,PO,BG,BI,BJ,CA,COM,JR,PAL,PL,PU,SW,TB,TN,TU,TY,VA,VP';
        }

        field(55005; "Shipping Identification Marks"; Code[20]) { DataClassification = ToBeClassified; }
        field(55006; "Est. No. on Product"; Code[20]) { DataClassification = ToBeClassified; }

        field(37002000; "Original Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002015; "Supply Chain Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002040; "Invoice at Shipped Price"; Boolean) { DataClassification = ToBeClassified; }
        field(37002041; "Price ID"; Integer) { DataClassification = ToBeClassified; }
        field(37002042; "Off-Invoice Allowance Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002060; "Delivery Route No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002061; "Delivery Stop No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002067; "Delivery Trip No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002081; "Quantity (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002085; "Qty. Invoiced (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002093; "Total Net Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(37002124; "Accrual Amount (Price)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002660; "Comment"; Text[30]) { DataClassification = ToBeClassified; }
        field(37002762; "Contract No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002763; "Outstanding Qty. (Contract)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002764; "Outstanding Qty. (Cont. Line)"; Decimal) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}