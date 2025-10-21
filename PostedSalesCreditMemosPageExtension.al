pageextension 50144 "Posted Sales Cr. Memos Ext" extends "Posted Sales Credit Memos" //144
{
    actions
    {
        // ======================
        // Area: Processing
        // ======================
        addlast(Processing)
        {
            group(CrMemoGrpExt)
            {
                Caption = '&Cr. Memo';

                action(CardExt)
                {
                    Caption = 'Card';
                    ApplicationArea = All;
                    // Open the Posted Sales Credit Memo card for the selected row
                    RunObject = page "Posted Sales Credit Memo";
                    RunPageLink = "No." = field("No.");
                }

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for the selected Posted Sales Credit Memo.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for the selected Posted Sales Credit Memo.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for the selected Posted Sales Credit Memo.');
                    end;
                }

                action(IncomingDocumentExt)
                {
                    Caption = 'Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Incoming Document linked to this Posted Sales Credit Memo.');
                    end;
                }
            }
        }

        // ======================
        // Area: Reporting
        // ======================
        addlast(Reporting)
        {
            group(ElectronicDocGrpExt)
            {
                Caption = '&Electronic Document';

                action(ElectronicSendExt)
                {
                    Caption = 'S&end';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send e-document for the selected credit memo.');
                    end;
                }

                action(ElectronicExportXmlExt)
                {
                    Caption = 'Export E-Document as &XML';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Export e-document as XML.');
                    end;
                }

                action(ElectronicCancelExt)
                {
                    Caption = '&Cancel';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Cancel e-document.');
                    end;
                }
            }

            // Singles from your list
            action(SendDocExt)
            {
                Caption = 'Send';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Send Posted Sales Credit Memo.');
                end;
            }

            action(PrintExt)
            {
                Caption = '&Print';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Print Posted Sales Credit Memo.');
                end;
            }

            action(EmailExt)
            {
                Caption = '&Email';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Email Posted Sales Credit Memo.');
                end;
            }

            action(NavigateExt)
            {
                Caption = '&Navigate';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Open Navigate for Posted Sales Credit Memo.');
                end;
            }

            action(SalesCreditMemoReportExt)
            {
                Caption = 'Sales - Credit Memo';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Run "Sales - Credit Memo" report.');
                end;
            }
        }

        // ======================
        // Area: Navigation (insights/analysis shortcuts)
        // ======================
        addlast(Navigation)
        {
            group(InsightsGrpExt)
            {
                Caption = 'Insights';

                action(OutstandingSOAgingExt)
                {
                    Caption = 'Outstanding Sales Order Aging';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Outstanding Sales Order Aging.');
                    end;
                }

                action(OutstandingSOStatusExt)
                {
                    Caption = 'Outstanding Sales Order Status';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Outstanding Sales Order Status.');
                    end;
                }

                action(DailyInvoicingReportExt)
                {
                    Caption = 'Daily Invoicing Report';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Run Daily Invoicing Report.');
                    end;
                }

                action(ActivityLogExt)
                {
                    Caption = 'Activity Log';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Activity Log.');
                    end;
                }
            }
        }
    }
}