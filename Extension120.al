tableextension 50120 "Purch Rcpt Header Ext" extends "Purch. Rcpt. Header" //120
{
    fields
    {
        field(50000; "Pickup Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Pickup Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(50100; "Pallet Label"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(51200; "EDI Order"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52004; "Cubic Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52013; "Total Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52014; "Total Cases"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52015; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52016; "Carrier"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(52017; "Add-to Pickup Load"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52018; "Created By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(52019; "Order Ship-to Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002060; "Pickup Location Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002061; "Pickup Load No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002660; "Received By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002661; "Checked By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002662; "Recorder Unit No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(37002663; "Low Temperature"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002664; "High Temperature"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002686; "Commodity Manifest Order"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002695; "Commodity P.O. Type"; Option)
        {
            OptionMembers = Blank,Type1,Type2;
            OptionCaption = ' ,Type 1,Type 2';
            DataClassification = ToBeClassified;
        }
    }
}
