pageextension 50143 "Posted Sales Invoices Ext" extends "Posted Sales Invoices" //143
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

                action(CardExt)
                {
                    Caption = 'Card';
                    ApplicationArea = All;
                    // Open the posted sales invoice card for the current record
                    RunObject = page "Posted Sales Invoice";
                    RunPageLink = "No." = field("No.");
                }

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for the selected Posted Sales Invoice.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for the selected Posted Sales Invoice.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for the selected Posted Sales Invoice.');
                    end;
                }

                action(IncomingDocumentExt)
                {
                    Caption = 'Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Incoming Document for the selected Posted Sales Invoice.');
                    end;
                }
            }

            group(DynamicsCRMGrpExt)
            {
                Caption = 'Dynamics CRM';

                action(InvoiceCrmExt)
                {
                    Caption = 'Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open linked CRM Invoice.');
                    end;
                }

                action(CreateInvoiceInCrmExt)
                {
                    Caption = 'Create Invoice in Dynamics CRM';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Create Invoice in Dynamics CRM for this Posted Sales Invoice.');
                    end;
                }
            }
        }

        // ======================
        // Area: Reporting
        // ======================
        addlast(Reporting)
        {
            group(ElectronicDocumentGrpExt)
            {
                Caption = '&Electronic Document';

                action(ElectronicSendExt)
                {
                    Caption = 'S&end';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send electronic document.');
                    end;
                }

                action(ElectronicExportXmlExt)
                {
                    Caption = 'Export E-Document as &XML';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Export electronic document as XML.');
                    end;
                }

                action(ElectronicCancelExt)
                {
                    Caption = '&Cancel';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Cancel electronic document.');
                    end;
                }
            }

            group(EDIGrpExt)
            {
                Caption = 'EDI';

                action(SendEdiInvoiceExt)
                {
                    Caption = 'Send EDI &Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send EDI invoice.');
                    end;
                }
            }

            // The remaining single actions from your list
            action(SendDocExt)
            {
                Caption = 'Send';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Send Posted Sales Invoice.');
                end;
            }

            action(PrintExt)
            {
                Caption = '&Print';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Print Posted Sales Invoice.');
                end;
            }

            action(EmailExt)
            {
                Caption = '&Email';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Email Posted Sales Invoice.');
                end;
            }

            action(NavigateExt)
            {
                Caption = '&Navigate';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Open Navigate for Posted Sales Invoice.');
                end;
            }

            action(SalesInvoiceReportExt)
            {
                Caption = 'Sales - Invoice';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Run "Sales - Invoice" report.');
                end;
            }

            action(SalesInvoiceAsiaExt)
            {
                Caption = 'Sales Invoice Asia';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Run "Sales Invoice Asia" report.');
                end;
            }
        }

        // ======================
        // Area: Navigation
        // ======================
        addlast(Navigation)
        {
            group(InsightsGrpExt)
            {
                Caption = 'Insights';

                action(OutstandingSalesOrderAgingExt)
                {
                    Caption = 'Outstanding Sales Order Aging';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Outstanding Sales Order Aging.');
                    end;
                }

                action(OutstandingSalesOrderStatusExt)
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