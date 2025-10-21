pageextension 50134 "Posted Sales CrMemo Ext" extends "Posted Sales Credit Memo" //134
{
    actions
    {
        // Main ribbon group on this page is "&Cr. Memo"
        addlast(Processing)
        {
            group(CrMemoGroupExt)
            {
                Caption = '&Cr. Memo';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics.');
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

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions.');
                    end;
                }

                action(ApprovalsExt)
                {
                    Caption = 'Approvals';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Approvals.');
                    end;
                }

                action(CreditCardTransLogExt)
                {
                    Caption = 'Credit Cards Transaction Lo&g Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Credit Card Transaction Log Entries.');
                    end;
                }
            }

            // Electronic Document group
            group(ElectronDocGroupExt)
            {
                Caption = '&Electronic Document';

                action(EDocSendExt)
                {
                    Caption = 'S&end';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send electronic document.');
                    end;
                }

                action(EDocExportXmlExt)
                {
                    Caption = 'Export E-Document as &XML';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Export e-document as XML.');
                    end;
                }

                action(EDocCancelExt)
                {
                    Caption = '&Cancel';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Cancel electronic document.');
                    end;
                }

                action(EDocSend2Ext)
                {
                    Caption = 'Send';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Send (alt).');
                    end;
                }

                action(PrintExt)
                {
                    Caption = '&Print';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print posted sales credit memo.');
                    end;
                }

                action(EmailExt)
                {
                    Caption = '&Email';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Email posted sales credit memo.');
                    end;
                }

                action(NavigateExt)
                {
                    Caption = '&Navigate';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Navigate.');
                    end;
                }

                action(ActivityLogExt)
                {
                    Caption = 'Activity Log';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open activity log.');
                    end;
                }
            }

            // Incoming Document group
            group(IncomingDocGroupExt)
            {
                Caption = 'Incoming Document';

                action(ViewIncomingDocExt)
                {
                    Caption = 'View Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: View incoming document.');
                    end;
                }

                action(SelectIncomingDocExt)
                {
                    Caption = 'Select Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Select incoming document.');
                    end;
                }

                action(CreateIncomingDocFromFileExt)
                {
                    Caption = 'Create Incoming Document from File';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Create incoming document from file.');
                    end;
                }
            }
        }
    }
}