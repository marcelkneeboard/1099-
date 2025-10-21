pageextension 50131 "Posted Sales Shpt Subform Ext" extends "Posted Sales Shpt. Subform" //131
{
    actions
    {
        addlast(Processing)
        {
            group("Functions Ext")
            {
                Caption = 'F&unctions';

                action(TrackPackageExt)
                {
                    Caption = '&Track Package';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Track Package logic');
                    end;
                }

                action(OrderTrackingExt)
                {
                    Caption = 'Order Tra&cking';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Order Tracking logic');
                    end;
                }

                action(UndoShipmentExt)
                {
                    Caption = '&Undo Shipment';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Undo Shipment logic');
                    end;
                }

                action(SettlementExt)
                {
                    Caption = 'Settlement';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Settlement logic');
                    end;
                }
            }

            group("Line Ext")
            {
                Caption = '&Line';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Dimensions');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Comments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Comments');
                    end;
                }

                action(ItemTrackingEntriesExt)
                {
                    Caption = 'Item Tracking Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Item Tracking Entries');
                    end;
                }

                action(AssembleToOrderExt)
                {
                    Caption = 'Assemble-to-Order';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Assemble-to-Order logic');
                    end;
                }

                action(ItemInvoiceLinesExt)
                {
                    Caption = 'Item Invoice Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Item Invoice Lines');
                    end;
                }
            }
        }
    }
}