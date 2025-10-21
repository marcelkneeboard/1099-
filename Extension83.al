tableextension 50083 "Item Journal Line Ext" extends "Item Journal Line" //83
{
    fields
    {
        field(50001; "Actual Weight LB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002000; "Writeoff Responsibility"; Option)
        {
            // ( ,Company,Vendor)
            OptionMembers = " ",Company,Vendor;
            OptionCaption = ',Company,Vendor';
            DataClassification = ToBeClassified;
        }

        field(37002001; "Don't Apply"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002002; "Rounding Adjustment Type"; Option)
        {
            // ( ,Near-Zero,Fixed Alt. Qty.)
            OptionMembers = " ",Near_Zero,Fixed_Alt_Qty;
            OptionCaption = ',Near-Zero,Fixed Alt. Qty.';
            DataClassification = ToBeClassified;
        }

        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002021; "Release Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(37002022; "New Lot Status Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002026; "Supplier Lot No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002049; "Amount (FOB)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002050; "Amount (Freight)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002060; "Delivery Route No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002080; "Alt. Qty. Transaction No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002085; "Invoiced Qty. (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002088; "Qty. (Alt.) (Calculated)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002089; "Qty. (Alt.) (Phys. Inventory)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002090; "Scrap Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002100; "Pick Source Type"; Option)
        {
            // ( ,Sales Order,Purchase Return Order,Outbound Transfer)
            OptionMembers = " ",Sales_Order,Purchase_Return_Order,Outbound_Transfer;
            OptionCaption = ',Sales Order,Purchase Return Order,Outbound Transfer';
            DataClassification = ToBeClassified;
        }

        field(37002101; "Pick Source No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002102; "Pick Source Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002460; "Expected Output Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002461; "Expected Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002560; "Container License Plate"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002561; "Old Container License Plate"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002562; "Old Container ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002563; "New Container License Plate"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002564; "New Container ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002565; "Container Master Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(37002566; "Skip Container Posting"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002567; "Shipping Container"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002568; "Loose Qty. (Base)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002569; "Loose Qty. (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002660; "Receiving Reason Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002661; "Farm"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

        field(37002662; "Brand"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

        field(37002663; "Repack"; Option)
        {
            // ( ,Sales,Order)
            OptionMembers = " ",Sales,Order;
            OptionCaption = ',Sales,Order';
            DataClassification = ToBeClassified;
        }

        field(37002664; "Country/Region of Origin Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002665; "Creation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(37002680; "Commodity Class Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002760; "Override Loose Lot Control"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002801; "Maint. Ledger Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
}








