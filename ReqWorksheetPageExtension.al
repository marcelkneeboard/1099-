pageextension 50991 "ReqWorksheet Ext_50991" extends "Req. Worksheet" //291
{
    actions
    {
        // ======================
        // Area: Processing
        // ======================
        addlast(Processing)
        {
            // ----- &Line -----
            group(LineGrpExt)
            {
                Caption = '&Line';

                action(CardExt)
                {
                    Caption = 'Card';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Card for selected line.');
                    end;
                }

                action(PurchaseEntriesExt)
                {
                    Caption = 'Purchase Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Purchase Entries related to this line.');
                    end;
                }

                // Item Availability by
                group(ItemAvailabilityByGrpExt)
                {
                    Caption = 'Item Availability by';

                    action(AvailEventExt)
                    {
                        Caption = 'Event';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Event.');
                        end;
                    }

                    action(AvailPeriodExt)
                    {
                        Caption = 'Period';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Period.');
                        end;
                    }

                    action(AvailVariantExt)
                    {
                        Caption = 'Variant';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Variant.');
                        end;
                    }

                    action(AvailLocationExt)
                    {
                        Caption = 'Location';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Location.');
                        end;
                    }

                    action(AvailBOMLevelExt)
                    {
                        Caption = 'BOM Level';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by BOM Level.');
                        end;
                    }

                    action(AvailTimelineExt)
                    {
                        Caption = 'Timeline';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability Timeline.');
                        end;
                    }
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for this line.');
                    end;
                }

                action(ItemTrackingLinesExt)
                {
                    Caption = 'Item &Tracking Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Tracking Lines.');
                    end;
                }
            }

            // ----- F&unctions -----
            group(FunctionsGrpExt)
            {
                Caption = 'F&unctions';

                action(CalcPlanExt)
                {
                    Caption = 'Calculate Plan';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Calculate Plan.');
                    end;
                }

                action(CreatePOExt)
                {
                    Caption = 'Create Purchase Order';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedIsBig = true;
                    trigger OnAction()
                    begin
                        Message('TODO: Create Purchase Order.');
                    end;
                }

                action(CreatePOByCustomerExt)
                {
                    Caption = 'Create Purchase Order by Customer';
                    ApplicationArea = All;

                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()

                    begin
                        Message('TODO: Create Purchase Order by Customer.');
                    end;
                }

                // Test/utility actions (optional)
                action(TestCopyLinesExt)
                {
                    Caption = 'TEST Step 1: Copy Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: TEST Step 1 - Copy Lines.');
                    end;
                }

                action(TestGetSalesOrdersExt)
                {
                    Caption = 'TEST Step 2: Get Sales Orders';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: TEST Step 2 - Get Sales Orders.');
                    end;
                }

                action(ReserveExt)
                {
                    Caption = '&Reserve';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Reserve.');
                    end;
                }

                action(CarryOutActionMsgExt)
                {
                    Caption = 'Carry &Out Action Message';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Carry out action messages.');
                    end;
                }
            }

            // ----- Order Tracking -----
            group(OrderTrackingGrpExt)
            {
                Caption = 'Order Tracking';

                action(OrderTrackingExt)
                {
                    Caption = 'Order &Tracking';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Order Tracking.');
                    end;
                }
            }

            // ----- Drop Shipment -----
            group(DropShipmentGrpExt)
            {
                Caption = 'Dr&op Shipment';

                action(GetSalesOrdersDropExt)
                {
                    Caption = 'Get &Sales Orders';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Drop Shipment - Get Sales Orders.');
                    end;
                }

                action(SalesOrderDropExt)
                {
                    Caption = 'Sales &Order';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Sales Order (Drop Shipment).');
                    end;
                }
            }

            // ----- Special Order -----
            group(SpecialOrderGrpExt)
            {
                Caption = 'Speci&al Order';

                action(GetSalesOrdersSpecExt)
                {
                    Caption = 'Get &Sales Orders';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Special Order - Get Sales Orders.');
                    end;
                }

                action(SalesOrderSpecExt)
                {
                    Caption = 'Sales &Order';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Sales Order (Special Order).');
                    end;
                }
            }
        }

        // ======================
        // Area: Reporting
        // ======================
        addlast(Reporting)
        {
            group(InventoryInsightsGrpExt)
            {
                Caption = 'Inventory Insights';

                action(InventoryAvailabilityExt)
                {
                    Caption = 'Inventory Availability';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Inventory Availability.');
                    end;
                }

                action(StatusExt)
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Status.');
                    end;
                }

                action(InventoryAvailabilityPlanExt)
                {
                    Caption = 'Inventory - Availability Plan';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Inventory - Availability Plan.');
                    end;
                }

                action(InventoryOrderDetailsExt)
                {
                    Caption = 'Inventory Order Details';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Inventory Order Details.');
                    end;
                }

                action(InventoryPurchaseOrdersExt)
                {
                    Caption = 'Inventory Purchase Orders';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Inventory Purchase Orders.');
                    end;
                }
            }
        }
    }
}