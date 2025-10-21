pageextension 50104 "Sales CrMemo Subform Ext" extends "Sales Cr. Memo Subform" //96
{
    layout
    {
        // Add to the base page repeater (named Control1 in standard objects)
        addlast(Control1)
        {
            // --- Identification / item selection ---
            field(Ext_Type; Rec.Type)
            {
                Caption = 'Type';
            }
            field(Ext_No; Rec."No.")
            {
                Caption = 'No.';
            }
            field(Ext_VariantCode; Rec."Variant Code")
            {
                Caption = 'Variant Code';
            }
            field(Ext_Description; Rec.Description)
            {
                Caption = 'Description';
            }
            field(Ext_Description2; Rec."Description 2")
            {
                Caption = 'Pack Size'; // your desired caption
            }

            // --- Dimensions / reasons (standard only) ---
            field(Ext_ShortcutDim1; Rec."Shortcut Dimension 1 Code")
            {
                Caption = 'Shortcut Dimension 1 Code';
            }
            field(Ext_ShortcutDim2; Rec."Shortcut Dimension 2 Code")
            {
                Caption = 'Shortcut Dimension 2 Code';
            }
            field(Ext_ReturnReason; Rec."Return Reason Code")
            {
                Caption = 'Return Reason Code';
            }

            // --- Location / bin / reservation ---
            field(Ext_LocationCode; Rec."Location Code")
            {
                Caption = 'Location Code';
            }
            field(Ext_BinCode; Rec."Bin Code")
            {
                Caption = 'Bin Code';
            }
            field(Ext_Reserve; Rec.Reserve)
            {
                Caption = 'Reserve';
            }

            // --- Quantities & UOM (standard) ---
            field(Ext_Quantity; Rec.Quantity)
            {
                Caption = 'Quantity';
            }
            field(Ext_ReservedQty; Rec."Reserved Quantity")
            {
                Caption = 'Reserved Quantity';
            }
            field(Ext_UOMCode; Rec."Unit of Measure Code")
            {
                Caption = 'Unit of Measure Code';
            }
            field(Ext_UOM; Rec."Unit of Measure")
            {
                Caption = 'Unit of Measure';
            }
            field(Ext_LotNo; Rec."Lot No.")
            {
                Caption = 'Lot No.';
            }

            // --- Prices / discounts / amounts (standard) ---
            field(Ext_UnitCostLCY; Rec."Unit Cost (LCY)")
            {
                Caption = 'Unit Cost ($)'; // your caption mapping
            }
            field(Ext_UnitPrice; Rec."Unit Price")
            {
                Caption = 'Unit Price';
            }
            field(Ext_LineDiscPct; Rec."Line Discount %")
            {
                Caption = 'Line Discount %';
            }
            field(Ext_LineDiscAmt; Rec."Line Discount Amount")
            {
                Caption = 'Line Discount Amount';
            }
            field(Ext_AllowInvDisc; Rec."Allow Invoice Disc.")
            {
                Caption = 'Allow Invoice Disc.';
            }
            field(Ext_InvDiscAmt; Rec."Inv. Discount Amount")
            {
                Caption = 'Inv. Discount Amount';
            }
            field(Ext_LineAmount; Rec."Line Amount")
            {
                Caption = 'Line Amount';
            }
            field(Ext_AmtInclVAT; Rec."Amount Including VAT")
            {
                Caption = 'Amount Including Tax'; // your caption mapping
            }

            // --- Tax (standard) ---
            field(Ext_TaxLiable; Rec."Tax Liable")
            {
                Caption = 'Tax Liable';
            }
            field(Ext_TaxAreaCode; Rec."Tax Area Code")
            {
                Caption = 'Tax Area Code';
            }
            field(Ext_TaxGroupCode; Rec."Tax Group Code")
            {
                Caption = 'Tax Group Code';
            }

            // --- Jobs / deferrals (standard) ---
            field(Ext_JobNo; Rec."Job No.")
            {
                Caption = 'Job No.';
            }
            field(Ext_JobTaskNo; Rec."Job Task No.")
            {
                Caption = 'Job Task No.';
            }
            field(Ext_WorkTypeCode; Rec."Work Type Code")
            {
                Caption = 'Work Type Code';
            }
            field(Ext_BlanketNo; Rec."Blanket Order No.")
            {
                Caption = 'Blanket Order No.';
            }
            field(Ext_BlanketLineNo; Rec."Blanket Order Line No.")
            {
                Caption = 'Blanket Order Line No.';
            }
            field(Ext_DeferralCode; Rec."Deferral Code")
            {
                Caption = 'Deferral Code';
            }

            // --- Keys (standard) ---
            field(Ext_DocumentNo; Rec."Document No.")
            {
                Caption = 'Document No.';
            }
            field(Ext_LineNo; Rec."Line No.")
            {
                Caption = 'Line No.';
            }
        }
    }

    actions
    {
        // Add a small, safe custom group under Processing so we don’t clash with base actions
        addlast(Processing)
        {
            group(LineExt)
            {
                Caption = '&Line (Ext)';

                group(ItemAvailabilityByExt)
                {
                    Caption = 'Item Availability by';
                    action(AvailEventExt)
                    {
                        ApplicationArea = All;
                        Caption = 'Event';
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Event');
                        end;
                    }
                    action(AvailPeriodExt)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Period');
                        end;
                    }
                    action(AvailVariantExt)
                    {
                        ApplicationArea = All;
                        Caption = 'Variant';
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Variant');
                        end;
                    }
                    action(AvailLocationExt)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Location');
                        end;
                    }
                    action(AvailBOMLevelExt)
                    {
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by BOM Level');
                        end;
                    }
                }

                action(DimensionsExt)
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    trigger OnAction()
                    begin
                        Message('TODO: Dimensions');
                    end;
                }
                action(CommentsExt)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    trigger OnAction()
                    begin
                        Message('TODO: Comments');
                    end;
                }
                action(ItemChargeAssignExt)
                {
                    ApplicationArea = All;
                    Caption = 'Item Charge Assignment';
                    trigger OnAction()
                    begin
                        Message('TODO: Item Charge Assignment');
                    end;
                }
                action(ItemTrackingLinesExt)
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking Lines';
                    trigger OnAction()
                    begin
                        Message('TODO: Item Tracking Lines');
                    end;
                }
                action(SalesHistoryExt)
                {
                    ApplicationArea = All;
                    Caption = 'Sales History';
                    trigger OnAction()
                    begin
                        Message('TODO: Sales History');
                    end;
                }
                action(DeferralScheduleExt)
                {
                    ApplicationArea = All;
                    Caption = 'Deferral Schedule';
                    trigger OnAction()
                    begin
                        Message('TODO: Deferral Schedule');
                    end;
                }
            }

            group(FunctionsExt)
            {
                Caption = 'F&unctions (Ext)';
                action(ExplodeBOMExt)
                {
                    ApplicationArea = All;
                    Caption = 'E&xplode BOM';
                    trigger OnAction()
                    begin
                        Message('TODO: Explode BOM');
                    end;
                }
                action(InsertExtTextExt)
                {
                    ApplicationArea = All;
                    Caption = 'Insert &Ext. Text';
                    trigger OnAction()
                    begin
                        Message('TODO: Insert Extended Text');
                    end;
                }
                action(GetReturnReceiptLinesExt)
                {
                    ApplicationArea = All;
                    Caption = 'Get Return &Receipt Lines';
                    trigger OnAction()
                    begin
                        Message('TODO: Get Return Receipt Lines');
                    end;
                }
            }
        }
    }
}