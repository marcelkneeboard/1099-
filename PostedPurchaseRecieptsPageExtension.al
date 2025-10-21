pageextension 50145 "Posted Purch Receipts Ext" extends "Posted Purchase Receipts" //145
{
    actions
    {
        // ======================
        // Area: Processing
        // ======================
        addlast(Processing)
        {
            group(ReceiptGrpExt)
            {
                Caption = '&Receipt';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for the selected Posted Purchase Receipt.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for the selected Posted Purchase Receipt.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for the selected Posted Purchase Receipt.');
                    end;
                }

                separator(ProcSepExt) { Caption = '----------------'; }

                action(DataSheetsExt)
                {
                    Caption = 'Data Sheets';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Data Sheets related to this receipt.');
                    end;
                }

                action(LinkLotsToSalesLinesExt)
                {
                    Caption = 'Link Lots To Sales Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Link lots to sales lines.');
                    end;
                }
            }
        }

        // ======================
        // Area: Reporting
        // ======================
        addlast(Reporting)
        {
            action(PrintReceiptExt)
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
                    Message('TODO: Print labels for Posted Purchase Receipt.');
                end;
            }

            action(NavigateExt)
            {
                Caption = '&Navigate';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('TODO: Open Navigate for Posted Purchase Receipt.');
                end;
            }
        }
    }
}