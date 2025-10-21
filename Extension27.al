tableextension 50027 "Item Ext" extends Item //27
{
    fields
    {
        field(50000; "Case Count/Pack"; Integer) { DataClassification = ToBeClassified; }
        field(50001; "Case Gross Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(50002; "Case Net Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(50003; "Cases Per Layer"; Integer) { DataClassification = ToBeClassified; }
        field(50004; "Cases Per Pallet"; Integer) { DataClassification = ToBeClassified; }
        field(50005; "Cubic"; Decimal) { DataClassification = ToBeClassified; }
        field(50006; "Case Depth"; Decimal) { DataClassification = ToBeClassified; }
        field(50007; "Case Width"; Decimal) { DataClassification = ToBeClassified; }
        field(50008; "Case Height"; Decimal) { DataClassification = ToBeClassified; }
        field(50009; "Case Crushed Weight"; Decimal) { DataClassification = ToBeClassified; }
        field(50010; "Item Depth"; Decimal) { DataClassification = ToBeClassified; }
        field(50011; "Item Width"; Decimal) { DataClassification = ToBeClassified; }
        field(50012; "Item Height"; Decimal) { DataClassification = ToBeClassified; }
        field(50013; "Item Cube"; Decimal) { DataClassification = ToBeClassified; }
        field(50014; "Case GTIN"; Text[50]) { DataClassification = ToBeClassified; }
        field(50015; "Manufacturer"; Text[50]) { DataClassification = ToBeClassified; }
        field(50016; "Manufacturer Address"; Text[50]) { DataClassification = ToBeClassified; }
        field(50017; "Gainesville-USDA Plant Est No."; Text[50]) { DataClassification = ToBeClassified; }
        field(50018; "Wash-AMS Plant No."; Text[50]) { DataClassification = ToBeClassified; }
        field(50019; "AMS-Plant List"; Text[50]) { DataClassification = ToBeClassified; }
        field(50020; "FDA Plant Est. No."; Text[50]) { DataClassification = ToBeClassified; }
        field(50021; "Manufacturer Tax ID"; Text[50]) { DataClassification = ToBeClassified; }
        field(50022; "Vendor Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(50023; "Brand Category"; Code[10]) { DataClassification = ToBeClassified; }
        field(50030; "AMS Certificate"; Boolean) { DataClassification = ToBeClassified; }
        field(50050; "Master Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50051; "Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50052; "Sub Category"; Code[20]) { DataClassification = ToBeClassified; }
        field(50053; "Sales Channel"; Code[20]) { DataClassification = ToBeClassified; }
        field(50054; "Format Packaging"; Code[20]) { DataClassification = ToBeClassified; }
        field(50056; "Average Shelf Life"; Decimal) { DataClassification = ToBeClassified; }
        field(50100; "Case UPC"; Code[20]) { DataClassification = ToBeClassified; }
        field(50101; "Manufactured Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(50102; "Sales Order Min. Qty"; Decimal) { DataClassification = ToBeClassified; }
        field(50103; "Sales Order Min. Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(50104; "Case Net Weight KG"; Decimal) { DataClassification = ToBeClassified; }
        field(50105; "Case Gross Weight KG"; Decimal) { DataClassification = ToBeClassified; }
        field(50106; "Customer Guar. Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(50107; "Purchase Price"; Decimal) { DataClassification = ToBeClassified; }
        field(50108; "Allow Sales Order Price Change"; Boolean) { DataClassification = ToBeClassified; }

        field(50109; "Manufacturer Plant"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,POG1,POG3a,POG3b,POG4abc,POG5;
            OptionCaption = ',POG1,POG3a,POG3b,POG4abc,POG5';
        }

        field(50120; "RW Item"; Boolean) { DataClassification = ToBeClassified; }
        field(50125; "Meat Certificate Required"; Boolean) { DataClassification = ToBeClassified; }
        field(50126; "AMS Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(50127; "ASIA Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(50128; "Costa Rica Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(50129; "State Plant Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(50130; "HTS Code"; Text[50]) { DataClassification = ToBeClassified; }

        field(50200; "HACCP Category Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",_03B,_03C,_03D,_03E,_03F,_03G,_03H,_03I;
            OptionCaption = ',03B,03C,03D,03E,03F,03G,03H,03I';
        }

        field(50201; "Species"; Text[30]) { DataClassification = ToBeClassified; }
        field(50202; "Maturity Less Then 30 Months"; Boolean) { DataClassification = ToBeClassified; }
        field(50203; "Frozen Shelf Stable"; Boolean) { DataClassification = ToBeClassified; }

        field(50204; "Type Of Packages in Lot"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,BX,CS,CT,CX,DR,MB,PK,PO,BG,BI,BJ,CA,COM,JR,PAL,PL,PU,SW,TB,TN,TU,TY,VA,VP;
            OptionCaption = ',BX,CS,CT,CX,DR,MB,PK,PO,BG,BI,BJ,CA,COM,JR,PAL,PL,PU,SW,TB,TN,TU,TY,VA,VP';
        }

        field(50205; "Shipping Identification Marks"; Code[20]) { DataClassification = ToBeClassified; }
        field(50206; "Est. No. on Product"; Code[20]) { DataClassification = ToBeClassified; }
        // REMOVED 50207 "Purchasing Code" — already exists on base Item table.
        field(50208; "Use Vendor Number on Docs"; Boolean) { DataClassification = ToBeClassified; }
        field(50209; "Vendor Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(50210; "SO Qty Multiplier"; Decimal) { DataClassification = ToBeClassified; }
        field(50211; "Unit Price - All Customers"; Decimal) { DataClassification = ToBeClassified; }
        field(50212; "Blocked Reason Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(50213; "Pallet is Stackable"; Boolean) { DataClassification = ToBeClassified; }
        field(50214; "Max Cases Per Pallet"; Decimal) { DataClassification = ToBeClassified; }
        field(50215; "Meat Establishment"; Code[20]) { DataClassification = ToBeClassified; }
        field(50216; "Column1"; Decimal) { DataClassification = ToBeClassified; }
        field(50217; "Weighted Average"; Decimal) { DataClassification = ToBeClassified; }
        field(50218; "Hazmat Items"; Boolean) { DataClassification = ToBeClassified; }

        field(37002000; "Item Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Raw_Material,Packaging,Intermediate,Finished_Good,Container,Spare;
            OptionCaption = ',Raw Material,Packaging,Intermediate,Finished Good,Container,Spare';
        }
        field(37002001; "Proper Shipping Name"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002002; "Near-Zero Qty. Value"; Decimal) { DataClassification = ToBeClassified; }

        field(37002003; "Vendor Approval Required"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,No,Yes;
            OptionCaption = ',No,Yes';
        }

        field(37002015; "Supply Chain Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002020; "Quarantine Calculation"; DateFormula) { DataClassification = ToBeClassified; }
        field(37002021; "Lot Strength"; Boolean) { DataClassification = ToBeClassified; }

        field(37002022; "Lot No. Assignment Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = No_Series,Doc_No,Doc_No_Suffix,Date,Date_Suffix,Blank5,Blank6,Blank7,Blank8,Blank9,Custom;
            OptionCaption = 'No. Series,Doc. No.,Doc. No.+Suffix,Date,Date+Suffix,,,,,Custom';
        }

        field(37002023; "Freshness Calc. Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Days_To_Fresh,Best_If_Used_By,Sell_By;
            OptionCaption = ',Days To Fresh,Best If Used By,Sell By';
        }

        field(37002024; "Shelf Life"; DateFormula) { DataClassification = ToBeClassified; }
        field(37002040; "Price List Sequence No."; Code[10]) { DataClassification = ToBeClassified; }
        field(37002041; "Purchasing Group Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002042; "Usage Formula"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002060; "Pick Class Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002080; "Alternate Unit of Measure"; Code[10]) { DataClassification = ToBeClassified; }

        field(37002081; "Costing Unit"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Base,Alternate;
            OptionCaption = 'Base,Alternate';
        }

        field(37002082; "Catch Alternate Qtys."; Boolean) { DataClassification = ToBeClassified; }
        field(37002083; "Alternate Qty. Tolerance %"; Decimal) { DataClassification = ToBeClassified; }
        field(37002084; "Quantity on Hand (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002085; "Net Invoiced Qty. (Alt.)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002086; "Net Change (Alt.)"; Decimal) { DataClassification = ToBeClassified; }

        field(37002087; "Pricing Unit"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Base,Alternate;
            OptionCaption = 'Base,Alternate';
        }

        field(37002210; "Qty. on Repack"; Decimal) { DataClassification = ToBeClassified; }
        field(37002211; "Qty. on Repack Line"; Decimal) { DataClassification = ToBeClassified; }
        field(37002212; "Qty. on Repack Line-Trans. Out"; Decimal) { DataClassification = ToBeClassified; }
        field(37002213; "Qty. on Repack Line-Trans. In"; Decimal) { DataClassification = ToBeClassified; }
        field(37002340; "MSDS No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002341; "Chemical Composition Approved"; Boolean) { DataClassification = ToBeClassified; }
        field(37002460; "Weight UOM"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002461; "Volume UOM"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002462; "Formula"; Boolean) { DataClassification = ToBeClassified; }
        field(37002463; "Production Grouping Item"; Code[20]) { DataClassification = ToBeClassified; }
        field(37002464; "Forecast Quantity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002465; "Specific Gravity"; Decimal) { DataClassification = ToBeClassified; }
        field(37002466; "Production Grouping Variant"; Code[20]) { DataClassification = ToBeClassified; }
        field(37002467; "Auto Plan if Component"; Boolean) { DataClassification = ToBeClassified; }

        field(37002468; "BOM Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = BOM,Formula,Process;
            OptionCaption = 'BOM,Formula,Process';
        }

        field(37002565; "Non-Warehouse Item"; Boolean) { DataClassification = ToBeClassified; }
        field(37002660; "Country/Region of Origin Reqd."; Boolean) { DataClassification = ToBeClassified; }
        field(37002680; "Commodity Cost Item"; Boolean) { DataClassification = ToBeClassified; }
        field(37002685; "Comm. Manifest Lot Nos."; Code[10]) { DataClassification = ToBeClassified; }
        field(37002686; "Comm. Manifest UOM Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002687; "Comm. Payment Class Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002701; "Label Unit of Measure"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002760; "Replenishment Not Required"; Boolean) { DataClassification = ToBeClassified; }
        field(37002761; "Replenishment UOM Code"; Code[10]) { DataClassification = ToBeClassified; }

        field(37002762; "Replenishment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Warehouse,Cooler;
            OptionCaption = 'Warehouse,Cooler';
        }

        field(37002763; "Replenishment Areas Exist"; Boolean) { DataClassification = ToBeClassified; }
        field(37002764; "Fixed Prod. Bins Exist"; Boolean) { DataClassification = ToBeClassified; }
        field(37002800; "Part No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002860; "ESHA Code"; Integer) { DataClassification = ToBeClassified; }
        field(37002861; "Has Nutritional Data"; Boolean) { DataClassification = ToBeClassified; }
        field(37002862; "Ingredient Weight"; Decimal) { DataClassification = ToBeClassified; }

        field(37002863; "Ingredient Measure"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Ounce_weight,Pound,Microgram,Milligram,Gram,Kilogram,Liter,Gallon;
            OptionCaption = ',Ounce-weight,Pound,Microgram,Milligram,Gram,Kilogram,Liter,Gallon';
        }
    }
}