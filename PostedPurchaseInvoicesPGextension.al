pageextension 50146 "Posted Purch Invoices Ext" extends "Posted Purchase Invoices" //146
{
    actions
    {
        // ======================
        // Area: Processing
        // ======================
        addlast(Processing)
        {
            group(InvoiceGrpExt)
            {
                Caption = '&Invoice';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for the selected posted purchase invoice.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for the selected posted purchase invoice.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for the selected posted purchase invoice.');
                    end;
                }

                action(IncomingDocumentExt)
                {
                    Caption = 'Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Incoming Document for the selected posted purchase invoice.');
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
                    Message('TODO: Print Posted Purchase Invoice.');
                end;
            }

            action(NavigateExt)
            {
                Caption = '&Navigate';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Open Navigate for Posted Purchase Invoice.');
                end;
            }

            action(PurchaseInvoiceReportExt)
            {
                Caption = 'Purchase - Invoice';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Run "Purchase - Invoice" report for the selected document.');
                end;
            }
        }
    }
}