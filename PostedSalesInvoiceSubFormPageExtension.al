pageextension 50133 "Posted Sales Inv Subform Ext" extends "Posted Sales Invoice Subform" //133
{
    actions
    {
        // Add to the main actions area used by subforms
        addlast(Processing)
        {
            group(LineExt)
            {
                Caption = '&Line';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for posted sales invoice line.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for posted sales invoice line.');
                    end;
                }

                action(ItemTrackingEntriesExt)
                {
                    Caption = 'Item &Tracking Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Tracking Entries.');
                    end;
                }

                action(ItemShipmentLinesExt)
                {
                    Caption = 'Item Shipment &Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Shipment Lines.');
                    end;
                }

                action(DeferralScheduleExt)
                {
                    Caption = 'Deferral Schedule';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Deferral Schedule.');
                    end;
                }
            }
        }
    }
}