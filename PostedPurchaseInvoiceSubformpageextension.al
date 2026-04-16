pageextension 50189 "Posted Purch Inv Subf Ext" extends "Posted Purch. Invoice Subform" //139
{
    actions
    {
        // Subform actions usually live under the Processing area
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
                        Message('TODO: Open Dimensions from Posted Purch. Invoice Subform.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments from Posted Purch. Invoice Subform.');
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

                action(ItemReceiptLinesExt)
                {
                    Caption = 'Item Receipt &Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Receipt Lines.');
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