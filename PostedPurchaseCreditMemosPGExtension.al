pageextension 50147 "Posted Purch CrMemos Ext" extends "Posted Purchase Credit Memos" //147
{
    actions
    {
        // ======================
        // Area: Processing
        // ======================
        addlast(Processing)
        {
            group(CreditMemoGrpExt)
            {
                Caption = '&Cr. Memo';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for the selected posted purchase credit memo.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for the selected posted purchase credit memo.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for the selected posted purchase credit memo.');
                    end;
                }
            }

            group(InsightsGrpExt)
            {
                Caption = 'Insights';

                action(OutstandingPurchOrderAgingExt)
                {
                    Caption = 'Outstanding Purch. Order Aging';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Outstanding Purchase Order Aging.');
                    end;
                }

                action(OutstandingPurchOrderStatusExt)
                {
                    Caption = 'Outstanding Purch. Order Status';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Outstanding Purchase Order Status.');
                    end;
                }
            }
        }

        // ======================
        // Area: Reporting
        // ======================
        addlast(Reporting)
        {
            action(PrintExt)
            {
                Caption = '&Print';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Print Posted Purchase Credit Memo.');
                end;
            }

            action(NavigateExt)
            {
                Caption = '&Navigate';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Open Navigate for Posted Purchase Credit Memo.');
                end;
            }

            action(PurchaseCreditMemoReportExt)
            {
                Caption = 'Purchase - Credit Memo';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Run "Purchase - Credit Memo" report for the selected document.');
                end;
            }
        }
    }
}