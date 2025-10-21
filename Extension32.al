tableextension 50032 "Item Ledger Entry Ext" extends "Item Ledger Entry" //32
{
    fields
    {
        field(50000; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Actual Weight LB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Shelf Life Days"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Manufacturing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Reason Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002000; "Writeoff Responsibility"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Company,Vendor;
            OptionCaption = ' ,Company,Vendor';
        }
        field(37002001; "Posting Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(37002002; "Rounding Adjustment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","Near-Zero","Fixed Alt. Qty.";
            OptionCaption = ' ,Near-Zero,Fixed Alt. Qty.';
        }
        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002021; "Release Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37002049; "Sales Amount (FOB)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002050; "Sales Amount (Freight)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002060; "Delivery Route No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002082; "Remaining Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002083; "Invoiced Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002084; "Shipped Qty. Not Ret. (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002085; "Reserved Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002460; "Work Shift Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002680; "Commodity Class Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002801; "Maint. Ledger Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
}