pageextension 50102 "Purchase Order Subform Ext" extends "Purchase Order Subform"  //54
{
    layout
    {
        // Add to the main repeater of the base page (named Control1 in standard objects)
        addlast(Control1)
        {
            // --- Identification & item selection ---
            field(Ext_Type; Rec.Type) { Caption = 'Type'; }
            field(Ext_No; Rec."No.") { Caption = 'No.'; }
            field(Ext_VendorItemNo; Rec."Vendor Item No.") { Caption = 'Vendor Item No.'; }
            field(Ext_VariantCode; Rec."Variant Code") { Caption = 'Variant Code'; }
            field(Ext_Description; Rec.Description) { Caption = 'Description'; }
            field(Ext_Description2; Rec."Description 2") { Caption = 'Pack Size'; } // your caption

            // --- Dimensions / references (standard only) ---
            field(Ext_ShortcutDim1; Rec."Shortcut Dimension 1 Code") { Caption = 'Shortcut Dimension 1 Code'; }
            field(Ext_ShortcutDim2; Rec."Shortcut Dimension 2 Code") { Caption = 'Shortcut Dimension 2 Code'; }
            field(Ext_ReturnReason; Rec."Return Reason Code") { Caption = 'Return Reason Code'; }

            // --- Location / bin / reservation ---
            field(Ext_LocationCode; Rec."Location Code") { Caption = 'Location Code'; }
            field(Ext_BinCode; Rec."Bin Code") { Caption = 'Bin Code'; }
            field(Ext_ReservedQty; Rec."Reserved Quantity") { Caption = 'Reserved Quantity'; }

            // --- Quantities & UOM (standard) ---
            field(Ext_Quantity; Rec.Quantity) { Caption = 'Quantity'; }
            field(Ext_UOMCode; Rec."Unit of Measure Code") { Caption = 'Unit of Measure Code'; }
            field(Ext_QtyToReceive; Rec."Qty. to Receive") { Caption = 'Qty. to Receive'; }
            field(Ext_QtyReceived; Rec."Quantity Received") { Caption = 'Quantity Received'; }
            field(Ext_QtyToInvoice; Rec."Qty. to Invoice") { Caption = 'Qty. to Invoice'; }
            field(Ext_QtyInvoiced; Rec."Quantity Invoiced") { Caption = 'Quantity Invoiced'; }

            // --- Prices / costs / discounts (standard) ---
            field(Ext_DirectUnitCost; Rec."Direct Unit Cost") { Caption = 'Direct Unit Cost'; }
            field(Ext_IndirectCostPct; Rec."Indirect Cost %") { Caption = 'Indirect Cost %'; }
            field(Ext_UnitCostLCY; Rec."Unit Cost (LCY)") { Caption = 'Unit Cost ($)'; } // your caption mapping
            field(Ext_LineDiscPct; Rec."Line Discount %") { Caption = 'Line Discount %'; }
            field(Ext_LineDiscAmt; Rec."Line Discount Amount") { Caption = 'Line Discount Amount'; }
            field(Ext_LineAmount; Rec."Line Amount") { Caption = 'Line Amount'; }
            field(Ext_AllowInvDisc; Rec."Allow Invoice Disc.") { Caption = 'Allow Invoice Disc.'; }
            field(Ext_PrepaymentPct; Rec."Prepayment %") { Caption = 'Prepayment %'; }

            // --- Tax (standard) ---
            field(Ext_TaxLiable; Rec."Tax Liable") { Caption = 'Tax Liable'; }
            field(Ext_TaxAreaCode; Rec."Tax Area Code") { Caption = 'Tax Area Code'; }
            field(Ext_TaxGroupCode; Rec."Tax Group Code") { Caption = 'Tax Group Code'; }

            // --- Jobs / Deferrals (standard) ---
            field(Ext_JobNo; Rec."Job No.") { Caption = 'Job No.'; }
            field(Ext_JobTaskNo; Rec."Job Task No.") { Caption = 'Job Task No.'; }
            field(Ext_JobPlanningLineNo; Rec."Job Planning Line No.") { Caption = 'Job Planning Line No.'; }
            field(Ext_DeferralCode; Rec."Deferral Code") { Caption = 'Deferral Code'; }

            // --- Application / keys (standard) ---
            field(Ext_ApplToItemEntry; Rec."Appl.-to Item Entry") { Caption = 'Appl.-to Item Entry'; }
            field(Ext_DocumentNo; Rec."Document No.") { Caption = 'Document No.'; }
            field(Ext_LineNo; Rec."Line No.") { Caption = 'Line No.'; }
        }
    }
}