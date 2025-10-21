pageextension 50137 "Posted Purch Rcpt Sub Ext" extends "Posted Purchase Rcpt. Subform" //137
{
    actions
    {
        // Add actions at the end of the Processing area (safe spot for subform line actions)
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
                        Message('TODO: Open Dimensions for posted receipt line.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for posted receipt line.');
                    end;
                }

                action(ItemTrackingEntriesExt)
                {
                    Caption = 'Item &Tracking Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Item Tracking Entries.');
                    end;
                }

                action(ItemInvoiceLinesExt)
                {
                    Caption = 'Item Invoice &Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show related Item Invoice Lines.');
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
            }

            group(FunctionsExt)
            {
                Caption = 'Functions';

                action(OrderTrackingExt)
                {
                    Caption = 'Order &Tracking';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Order Tracking.');
                    end;
                }

                action(UndoReceiptExt)
                {
                    Caption = '&Undo Receipt';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Undo Receipt (not implemented).');
                    end;
                }
            }
        }
    }
}