pageextension 50141 "Posted Purch CrMemo Subf Ext" extends "Posted Purch. Cr. Memo Subform" //141
{
    actions
    {
        // Subform actions typically live under the Processing area
        addlast(Processing)
        {
            group(LineActionsExt)
            {
                Caption = '&Line';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions from Posted Purch. Cr. Memo Subform.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments from Posted Purch. Cr. Memo Subform.');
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

                action(ExtraChargesExt)
                {
                    Caption = 'E&xtra Charges';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Extra Charges.');
                    end;
                }

                action(ItemReturnShipmentLinesExt)
                {
                    Caption = 'Item Return Shipment &Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Return Shipment Lines.');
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