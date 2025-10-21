pageextension 50135 "Posted Sales CrMemo Sub Ext" extends "Posted Sales Cr. Memo Subform" //135
{
    actions
    {
        addlast(Processing)
        {
            group(LineGroupExt)
            {
                Caption = '&Line';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions (Posted Sales Cr. Memo Subform).');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments.');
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

                action(ItemReturnReceiptLinesExt)
                {
                    Caption = 'Item Return Receipt &Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Item Return Receipt Lines.');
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