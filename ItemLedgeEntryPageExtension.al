pageextension 50738 "Item Ledger Entries Ext" extends "Item Ledger Entries" //38
{
    layout
    {
        // Custom columns that DO exist on Item Ledger Entry
        // (If any of these are also missing on your table, comment them out or add those fields.)

        addafter("Expiration Date")
        {
            field(ShelfLifeDaysExt; Rec."Shelf Life Days")
            {
                Caption = 'Shelf Life Days';
                ApplicationArea = All;
                ToolTip = 'Calculated shelf life in days for this lot/entry.';
            }
        }

        addafter("Serial No.")
        {
            field(ActualWeightLbExt; Rec."Actual Weight LB")
            {
                Caption = 'Actual Weight LB';
                ApplicationArea = All;
                ToolTip = 'Actual weight (in pounds) posted on the entry.';
            }
        }

        addafter(Quantity)
        {
            field(QuantityAltExt; Rec."Quantity (Alt.)")
            {
                Caption = 'Quantity (Alt.)';
                ApplicationArea = All;
            }
            field(InvoicedQuantityAltExt; Rec."Invoiced Quantity (Alt.)")
            {
                Caption = 'Invoiced Quantity (Alt.)';
                ApplicationArea = All;
            }
            field(RemainingQuantityAltExt; Rec."Remaining Quantity (Alt.)")
            {
                Caption = 'Remaining Quantity (Alt.)';
                ApplicationArea = All;
            }
            field(ShippedNotReturnedAltExt; Rec."Shipped Qty. Not Ret. (Alt.)")
            {
                Caption = 'Shipped Qty. Not Ret. (Alt.)';
                ApplicationArea = All;
            }
        }

        addafter("Qty. per Unit of Measure")
        {
            field(CommodityClassCodeExt; Rec."Commodity Class Code")
            {
                Caption = 'Commodity Class Code';
                ApplicationArea = All;
            }
        }

        addafter("Cost Amount (Actual)")
        {
            field(CostAmtNonInvtblExt; Rec."Cost Amount (Non-Invtbl.)")
            {
                Caption = 'Cost Amount (Non-Invtbl.)';
                ApplicationArea = All;
            }
            field(CostAmtExpectedACYExt; Rec."Cost Amount (Expected) (ACY)")
            {
                Caption = 'Cost Amount (Expected) (ACY)';
                ApplicationArea = All;
            }
            field(CostAmtActualACYExt; Rec."Cost Amount (Actual) (ACY)")
            {
                Caption = 'Cost Amount (Actual) (ACY)';
                ApplicationArea = All;
            }
            field(CostAmtNonInvtblACYExt; Rec."Cost Amount (Non-Invtbl.)(ACY)")
            {
                Caption = 'Cost Amount (Non-Invtbl.) (ACY)';
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            group(EntryExt)
            {
                Caption = 'Entry';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    RunObject = Page "Dimension Set Entries";
                    RunPageLink = "Dimension Set ID" = FIELD("Dimension Set ID");
                }

                action(ValueEntriesExt)
                {
                    Caption = 'Value Entries';
                    ApplicationArea = All;
                    RunObject = Page "Value Entries";
                    RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                }

                action(AltQuantityEntriesExt)
                {
                    Caption = 'Alternate Quantity Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Hook this up to your Alternate Quantity Entries page/report.');
                    end;
                }
            }

            group(ApplicationExt)
            {
                Caption = 'Application';

                action(AppliedEntriesExt)
                {
                    Caption = 'Applied Entries';
                    ApplicationArea = All;
                    RunObject = Page "Item Application Entries";
                    RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                }

                action(ReservationEntriesExt)
                {
                    Caption = 'Reservation Entries';
                    ApplicationArea = All;
                    RunObject = Page "Reservation Entries";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Location Code" = FIELD("Location Code");
                }

                action(ApplicationWorksheetExt)
                {
                    Caption = 'Application Worksheet';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Hook this up to your Application Worksheet page.');
                    end;
                }
            }

            group(FunctionsExt)
            {
                Caption = 'Functions';

                action(OrderTrackingExt)
                {
                    Caption = 'Order Tracking';
                    ApplicationArea = All;
                    RunObject = Page "Order Tracking";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }

                action(CostTraceExt)
                {
                    Caption = 'Cost Trace';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Implement your Cost Trace navigation or report here.');
                    end;
                }

                action(ItemTracingExt)
                {
                    Caption = 'Item Tracing';
                    ApplicationArea = All;
                    RunObject = Page "Item Tracing";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }

                action(LotTracingExt)
                {
                    Caption = 'Lot Tracing';
                    ApplicationArea = All;
                    // If you have a dedicated Lot Tracing page, point to it; otherwise reuse Item Tracing.
                    RunObject = Page "Item Tracing";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }

                action(UpdateExpirationDateExt)
                {
                    Caption = 'Update Expiration Date';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Add your update-expiration routine here.');
                    end;
                }

                action(UpdateActualWeightExt)
                {
                    Caption = 'Update Actual Weight LB';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Add your actual-weight update routine here.');
                    end;
                }

                action(CalcShelfLifeDaysExt)
                {
                    Caption = 'CalculateShelfLifeDays';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('Call your shelf-life calculation codeunit here.');
                    end;
                }

                action(NavigateExt)
                {
                    Caption = 'Navigate';
                    ApplicationArea = All;
                    RunObject = Page Navigate;
                    RunPageLink = "Posting Date" = FIELD("Posting Date"),
                                  "Document No." = FIELD("Document No.");
                }
            }
        }
    }
}