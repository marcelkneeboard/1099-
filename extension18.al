tableextension 50018 "Customer Ext" extends Customer //18
{
    fields
    {
        field(50000; "Production Date Calc."; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Loading Container Calc."; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "VGM/Invoicing Calc."; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Port Cut off Calc."; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Customer Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Region Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        // UPDATED: Customer Date Format
        field(50011; "Customer Date Format"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = MM_DD_YYYY,DD_MM_YYYY,YYYY_MM_DD;
            OptionCaption = 'MM/DD/YYYY,DD/MM/YYYY,YYYY/MM/DD';
        }

        // UPDATED: Plant No.
        field(50100; "Plant No."; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Gainesville_USDA,Wash_AMS,AMS,FDA;
            OptionCaption = ',Gainesville-USDA,Wash-AMS,AMS,FDA';
        }

        // UPDATED: Sales Weight Code
        field(50101; "Sales Weight Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = LBS,KG;
            OptionCaption = 'LBS,KG';
        }

        field(50102; "E-Mail 2"; Text[250]) { DataClassification = ToBeClassified; }
        field(50103; "INCOTERMS"; Code[20]) { DataClassification = ToBeClassified; }
        field(50104; "Euler Coverage"; Boolean) { DataClassification = ToBeClassified; }
        field(50105; "AVR Eligible"; Boolean) { DataClassification = ToBeClassified; }
        field(50106; "Euler Coverage Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(50107; "Shipping Contact Phone No"; Text[30]) { DataClassification = ToBeClassified; }
        field(50112; "Heat Treated Pallets"; Boolean) { DataClassification = ToBeClassified; }
        field(50113; "No Double Stacking"; Boolean) { DataClassification = ToBeClassified; }
        field(50114; "Meat Inspection"; Boolean) { DataClassification = ToBeClassified; }
        field(50115; "Sed Required"; Boolean) { DataClassification = ToBeClassified; }
        field(50200; "Item Sales TF"; Decimal) { DataClassification = ToBeClassified; }
        field(50201; "Resource Sales TF"; Decimal) { DataClassification = ToBeClassified; }
        field(50202; "Allowances Invoices TF"; Decimal) { DataClassification = ToBeClassified; }
        field(50203; "Sales Line Discounts TF"; Decimal) { DataClassification = ToBeClassified; }
        field(50204; "Item Costs TF"; Decimal) { DataClassification = ToBeClassified; }
        field(50205; "Sales Invoice Discounts Tf"; Decimal) { DataClassification = ToBeClassified; }

        // UPDATED: Customer Order Frequency
        field(50206; "Customer Order Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Weekly,BiWeekly,Monthly,Quarterly,N_A,Bimonthly,New_Account,Varies,Biannual;
            OptionCaption = ',Weekly,BiWeekly,Monthly,Quarterly,N/A,Bimonthly,New Account,Varies,Biannual';
        }

        field(50207; "Sales Documents Footer Comment"; Text[250]) { DataClassification = ToBeClassified; }
        field(50208; "COVID19 Surcharge"; Boolean) { DataClassification = ToBeClassified; }
        field(50209; "COVID19 Surcharge Percent"; Decimal) { DataClassification = ToBeClassified; }
        field(50210; "Planned Growth Percent"; Decimal) { DataClassification = ToBeClassified; }
        field(50211; "Labeling Required"; Boolean) { DataClassification = ToBeClassified; }
        field(50212; "Print Arabic Label"; Boolean) { DataClassification = ToBeClassified; }
        field(50300; "EDI Customer"; Boolean) { DataClassification = ToBeClassified; }
        field(50301; "EDI Customer ID"; Text[30]) { DataClassification = ToBeClassified; }
        field(50302; "EDI Export Doc. Path"; Text[250]) { DataClassification = ToBeClassified; }
        field(50303; "Export Start Date"; Date) { DataClassification = ToBeClassified; }
        field(50304; "EDI Import Path"; Text[250]) { DataClassification = ToBeClassified; }
        field(50305; "FTP Site"; Text[100]) { DataClassification = ToBeClassified; }
        field(50306; "FTP User Name"; Text[50]) { DataClassification = ToBeClassified; }
        field(50307; "FTP Password"; Text[50]) { DataClassification = ToBeClassified; }
        field(50308; "Upload Path"; Text[100]) { DataClassification = ToBeClassified; }
        field(50309; "Download Path"; Text[100]) { DataClassification = ToBeClassified; }

        // UPDATED: Advance Notice Status
        field(50310; "Advance Notice Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Active,In_Active;
            OptionCaption = 'Active,In-Active';
        }

        field(50311; "EDI Import No."; Integer) { DataClassification = ToBeClassified; }
        field(50312; "ETA"; Boolean) { DataClassification = ToBeClassified; }
        field(50316; "EDI ID"; Code[20]) { DataClassification = ToBeClassified; }
        field(50317; "EDI Qualifier"; Text[30]) { DataClassification = ToBeClassified; }
        field(50318; "EDI Group ID"; Text[30]) { DataClassification = ToBeClassified; }

        // UPDATED: Minimum Order Basis
        field(37002000; "Minimum Order Basis"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,None,Amount,Weight,Quantity;
            OptionCaption = ',None,Amount,Weight,Quantity';
        }

        field(37002001; "Minimum Order Amount"; Decimal) { DataClassification = ToBeClassified; }

        field(37002002; "Minimum Order Unit of Measure"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        // UPDATED: Lot Pref. Enforcement Level
        field(37002020; "Lot Pref. Enforcement Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Warning,Error;
            OptionCaption = ',Warning,Error';
        }

        field(37002040; "Price Orders at Shipment"; Boolean) { DataClassification = ToBeClassified; }
        field(37002041; "Allow Off-Invoice Allowance"; Boolean) { DataClassification = ToBeClassified; }
        field(37002042; "Contract Items Only"; Boolean) { DataClassification = ToBeClassified; }
        field(37002043; "Use Sell-to Price Group"; Boolean) { DataClassification = ToBeClassified; }
        field(37002049; "FOB Pricing"; Boolean) { DataClassification = ToBeClassified; }
        field(37002060; "Default Delivery Route No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002061; "Default Delivery Stop No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002062; "No. of Standing Orders"; Integer) { DataClassification = ToBeClassified; }
        field(37002063; "Bill-To No. of Standing Orders"; Integer) { DataClassification = ToBeClassified; }

        // UPDATED: MSDS Distribution
        field(37002340; "MSDS Distribution"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Sell_to,Ship_to,Both;
            OptionCaption = 'Sell-to,Ship-to,Both';
        }

        // UPDATED: MSDS Frequency
        field(37002341; "MSDS Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = First_Order,Every_Order;
            OptionCaption = 'First Order,Every Order';
        }
    }
}