pageextension 50136 "Posted Purch Rcpt Ext" extends "Posted Purchase Receipt" //136
{
    actions
    {
        // Add your actions at the end of the Processing area (safe spot for line/record actions)
        addlast(Processing)
        {
            group(ReceiptGroupExt)
            {
                Caption = '&Receipt';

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

                action(ExtraChargesExt)
                {
                    Caption = 'E&xtra Charges';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Extra Charges.');
                    end;
                }

                action(DataSheetsExt)
                {
                    Caption = 'Data Sheets';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Data Sheets.');
                    end;
                }
            }

            group(ReceiptFunctionsExt)
            {
                Caption = 'Functions';

                action(PrintExt)
                {
                    Caption = '&Print';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Posted Purchase Receipt.');
                    end;
                }

                action(PrintLabelsExt)
                {
                    Caption = 'Print Labels';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Labels.');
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
            }
        }
    }
}