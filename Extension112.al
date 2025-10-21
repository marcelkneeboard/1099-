tableextension 50112 "Sales Invoice Header Ext" extends "Sales Invoice Header" //112
{
    fields
    {
        // Standard fields from table 112 are inherited — only add new custom fields below

        field(50000; "Estimated Arrival Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Sailing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Production Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Loading Container"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "VGM/Invoicing"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Port Cut Off Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Vessel"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Vessel Shipping Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(50100; "Appointment Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "INCOTERMS"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "ETD"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50105; "ETA"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50106; "AES"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50107; "Booking No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50108; "Container No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50109; "Seal No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50110; "Temp Recorder No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50111; "Shipping Line"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50112; "Heat Treated Pallets"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50113; "No Double Stacking"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50114; "Meat Inspection"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50115; "Sed Required"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50118; "Sales Documents Footer Comment"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50119; "Gross Weight Override"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50120; "Pallet Override"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50121; "Flight No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50122; "Gross Weight Override KG"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50123; "Net Weight Override KG"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50124; "Number of Units"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50132; "Consignee"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50310; "EDI Invoice Generated"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50311; "EDI Invoice Gen. Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50312; "EDI Invoice Gen. Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(51006; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(51200; "EDI Order"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(51203; "No. of Pallets on Container"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(37002000; "Cost is Adjusted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002049; "FOB Pricing"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002060; "Delivery Route No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002061; "Delivery Stop No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002062; "Delivery Driver No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002066; "Standing Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002122; "Accrual Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}