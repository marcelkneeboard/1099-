tableextension 50114 "Sales Cr. Memo Header Ext" extends "Sales Cr.Memo Header" //114
{
    fields
    {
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
        field(51006; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        // PR custom flags
        field(37002000; "Cost is Adjusted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002049; "FOB Pricing"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002122; "Accrual Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}