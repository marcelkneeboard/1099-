tableextension 50036 "Sales Header Ext" extends "Sales Header" //36
{
    fields
    {
        // ---- 50000+ custom fields ----
        field(50000; "Estimated Arrival Date"; Date) { DataClassification = ToBeClassified; }
        field(50001; "Sailing Date"; Date) { DataClassification = ToBeClassified; }
        field(50002; "Production Date"; Date) { DataClassification = ToBeClassified; }
        field(50003; "Loading Container"; Date) { DataClassification = ToBeClassified; }
        field(50004; "VGM/Invoicing"; Date) { DataClassification = ToBeClassified; }
        field(50005; "Port Cut Off Date"; Date) { DataClassification = ToBeClassified; }
        field(50006; "Vessel"; Code[20]) { DataClassification = ToBeClassified; }
        field(50007; "Vessel Shipping Time"; Time) { DataClassification = ToBeClassified; }
        field(50008; "Net Weight Total"; Decimal) { DataClassification = ToBeClassified; }
        field(50009; "Gross Weight Total"; Decimal) { DataClassification = ToBeClassified; }
        field(50010; "Hazmat Items"; Boolean) { DataClassification = ToBeClassified; }
        field(50011; "Frozen"; Boolean) { DataClassification = ToBeClassified; }
        field(50020; "Allow Entering Items W/O CR"; Boolean) { DataClassification = ToBeClassified; }
        field(50021; "Allow Release of Order W/O CR"; Boolean) { DataClassification = ToBeClassified; }

        field(50100; "Appointment Time"; Time) { DataClassification = ToBeClassified; }
        field(50103; "INCOTERMS"; Code[20]) { DataClassification = ToBeClassified; }
        field(50104; "ETD"; Code[20]) { DataClassification = ToBeClassified; }
        field(50105; "ETA"; Code[20]) { DataClassification = ToBeClassified; }
        field(50106; "AES"; Code[20]) { DataClassification = ToBeClassified; }
        field(50107; "Booking No."; Code[20]) { DataClassification = ToBeClassified; }
        field(50108; "Container No."; Code[20]) { DataClassification = ToBeClassified; }
        field(50109; "Seal No."; Code[20]) { DataClassification = ToBeClassified; }
        field(50110; "Temp Recorder No."; Code[20]) { DataClassification = ToBeClassified; }
        field(50111; "Shipping Line"; Code[20]) { DataClassification = ToBeClassified; }
        field(50112; "Heat Treated Pallets"; Boolean) { DataClassification = ToBeClassified; }
        field(50113; "No Double Stacking"; Boolean) { DataClassification = ToBeClassified; }
        field(50114; "Meat Inspection"; Boolean) { DataClassification = ToBeClassified; }
        field(50115; "Sed Required"; Boolean) { DataClassification = ToBeClassified; }
        field(50116; "Total Cases"; Decimal) { DataClassification = ToBeClassified; }
        field(50117; "Total Pallets"; Decimal) { DataClassification = ToBeClassified; }
        field(50118; "Sales Documents Footer Comment"; Text[250]) { DataClassification = ToBeClassified; }
        field(50119; "Gross Weight Override"; Decimal) { DataClassification = ToBeClassified; }
        field(50120; "Pallet Override"; Decimal) { DataClassification = ToBeClassified; }
        field(50121; "Flight No."; Code[20]) { DataClassification = ToBeClassified; }
        field(50122; "Gross Weight Override KG"; Decimal) { DataClassification = ToBeClassified; }
        field(50123; "Net Weight Override KG"; Decimal) { DataClassification = ToBeClassified; }
        field(50124; "Number of Units"; Decimal) { DataClassification = ToBeClassified; }

        field(50125; "Customer Weight Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = LBS,KG;
            OptionCaption = 'LBS,KG';
        }

        field(50127; "Labeling Required"; Boolean) { DataClassification = ToBeClassified; }
        field(50128; "Auto Lot Used"; Boolean) { DataClassification = ToBeClassified; }
        field(50132; "Consignee"; Code[10]) { DataClassification = ToBeClassified; }
        field(50133; "Release to Purchasing"; Boolean) { DataClassification = ToBeClassified; }

        field(50134; "Certification (Meat)"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Meat,Poultry,"Meat and Poultry","Siluriformes Fish","None of the Above";
            OptionCaption = ' ,Meat,Poultry,Meat and Poultry,Siluriformes Fish,None of the Above';
        }

        field(50136; "Release to Warehouse"; Boolean) { DataClassification = ToBeClassified; }

        field(50137; "Container Size"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","20","40";
            OptionCaption = ' ,20,40';
        }

        field(50138; "Temperature Control"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","34","0",Dry;
            OptionCaption = ' ,34,0,Dry';
        }

        field(50139; "SED"; Boolean) { DataClassification = ToBeClassified; }

        field(51006; "Created By"; Code[50]) { DataClassification = ToBeClassified; }
        field(51100; "Cancel Date"; Date) { DataClassification = ToBeClassified; }
        field(51200; "EDI Order"; Boolean) { DataClassification = ToBeClassified; }
        field(51201; "EDI Price Difference"; Boolean) { DataClassification = ToBeClassified; }
        field(51202; "Special Order"; Boolean) { DataClassification = ToBeClassified; }
        field(51203; "No. of Pallets on Container"; Integer) { DataClassification = ToBeClassified; }
        field(51204; "Promo Sales Invoice"; Code[20]) { DataClassification = ToBeClassified; }
        field(51205; "Created Date"; Date) { DataClassification = ToBeClassified; }

        field(37002001; "Posting Location Code"; Code[10]) { DataClassification = ToBeClassified; }
        field(37002002; "Pick Ticket Count"; Integer) { DataClassification = ToBeClassified; }
        field(37002004; "Allow Reopen"; Boolean) { DataClassification = ToBeClassified; }
        field(37002039; "Allow Order Below Minimum"; Boolean) { DataClassification = ToBeClassified; }
        field(37002040; "Price at Shipment"; Boolean) { DataClassification = ToBeClassified; }
        field(37002041; "Off-Invoice Allowance Exists"; Boolean) { DataClassification = ToBeClassified; }
        field(37002042; "Contract Items Only"; Boolean) { DataClassification = ToBeClassified; }
        field(37002043; "Use Sell-to Price Group"; Boolean) { DataClassification = ToBeClassified; }
        field(37002049; "FOB Pricing"; Boolean) { DataClassification = ToBeClassified; }
        field(37002050; "Amount (Freight)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002060; "Delivery Route No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002061; "Delivery Stop No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002062; "Delivery Driver No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002063; "Delivery Route Order"; Boolean) { DataClassification = ToBeClassified; }
        field(37002064; "Order Frequency"; DateFormula) { DataClassification = ToBeClassified; }
        field(37002065; "Next Order Date"; Date) { DataClassification = ToBeClassified; }
        field(37002066; "Standing Order No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002067; "Delivery Trip No."; Code[20]) { DataClassification = ToBeClassified; }
        field(37002100; "Lines to Ship"; Integer) { DataClassification = ToBeClassified; }
        field(37002120; "Promo/Rebate Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002121; "Commission Amount (LCY)"; Decimal) { DataClassification = ToBeClassified; }
        field(37002122; "Accrual Payment"; Boolean) { DataClassification = ToBeClassified; }
        field(37002400; "ADC Started"; Boolean) { DataClassification = ToBeClassified; }
    }
}