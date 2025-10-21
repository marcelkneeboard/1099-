pageextension 50132 "Posted Sales Invoice Ext" extends "Posted Sales Invoice" //132
{
    actions
    {
        // Add new groups/actions at the end of the Processing area
        addlast(Processing)
        {
            group("Invoice Ext")
            {
                Caption = '&Invoice';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions');
                    end;
                }

                action(ApprovalsExt)
                {
                    Caption = 'Approvals';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Show Approvals');
                    end;
                }

                action(ContainerOccupancyExt)
                {
                    Caption = 'Container Occupancy';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Container Occupancy');
                    end;
                }

                action(CreditCardTxnLogExt)
                {
                    Caption = 'Credit Cards Transaction Lo&g Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Credit Card Transaction Log Entries');
                    end;
                }
            }

            group("Dynamics CRM Ext")
            {
                Caption = 'Dynamics CRM';

                action(CrmInvoiceExt)
                {
                    Caption = 'Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open CRM Invoice');
                    end;
                }

                action(CrmCreateInvoiceExt)
                {
                    Caption = 'Create Invoice in Dynamics CRM';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Create Invoice in Dynamics CRM');
                    end;
                }
            }

            group("Electronic Document Ext")
            {
                Caption = '&Electronic Document';

                action(EDocSendExt)
                {
                    Caption = 'S&end';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send Electronic Document');
                    end;
                }

                action(EDocExportXmlExt)
                {
                    Caption = 'Export E-Document as &XML';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Export E-Document as XML');
                    end;
                }

                action(EDocCancelExt)
                {
                    Caption = '&Cancel';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Cancel Electronic Document');
                    end;
                }

                action(PrintExt)
                {
                    Caption = '&Print';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Posted Sales Invoice');
                    end;
                }

                action(PrintConsolidatedExt)
                {
                    Caption = 'Print Consolidated Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Consolidated Invoice');
                    end;
                }

                action(SalesInvoiceAsiaExt)
                {
                    Caption = 'Sales Invoice Asia';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Sales Invoice Asia');
                    end;
                }

                action(EmailExt)
                {
                    Caption = '&Email';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Email Posted Sales Invoice');
                    end;
                }

                action(NavigateExt)
                {
                    Caption = '&Navigate';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Navigate');
                    end;
                }

                action(ActivityLogExt)
                {
                    Caption = 'Activity Log';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Activity Log');
                    end;
                }
            }

            group("Incoming Document Ext")
            {
                Caption = 'Incoming Document';

                action(ViewIncomingDocExt)
                {
                    Caption = 'View Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: View Incoming Document');
                    end;
                }

                action(SelectIncomingDocExt)
                {
                    Caption = 'Select Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Select Incoming Document');
                    end;
                }

                action(CreateIncomingDocFromFileExt)
                {
                    Caption = 'Create Incoming Document from File';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Create Incoming Document from File');
                    end;
                }
            }

            group("EDI Ext")
            {
                Caption = 'EDI';

                action(SendEdiInvoiceExt)
                {
                    Caption = 'Send EDI &Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send EDI Invoice');
                    end;
                }

                action(ExportPostedSalesInvoiceExt)
                {
                    Caption = 'Export Posted Sales Invoice';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Export Posted Sales Invoice');
                    end;
                }
            }
        }
    }
}