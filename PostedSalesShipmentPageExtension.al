pageextension 50130 "Posted Sales Shipment Ext" extends "Posted Sales Shipment" //130
{
    actions
    {
        addlast(Processing)
        {
            group("Shipment Ext")
            {
                Caption = '&Shipment';

                action(StatsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Statistics for Posted Sales Shipment');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Comments';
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
                        Message('TODO: Show Dimensions');
                    end;
                }

                action(ApprovalsExt)
                {
                    Caption = 'Approvals';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Approvals');
                    end;
                }

                action(CertSupplyDetailsExt)
                {
                    Caption = 'Certificate of Supply Details';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Certificate of Supply Details');
                    end;
                }

                action(PrintCertSupplyExt)
                {
                    Caption = 'Print Certificate of Supply';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Certificate of Supply');
                    end;
                }

                action(CertOfOriginExt)
                {
                    Caption = 'Certificate Of Origin';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Certificate Of Origin');
                    end;
                }

                action(SalesShipmentReportExt)
                {
                    Caption = 'Sales Shipment';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Sales Shipment');
                    end;
                }

                action(DataSheetsExt)
                {
                    Caption = 'Data Sheets';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Data Sheets');
                    end;
                }

                group("Functions Ext")
                {
                    Caption = 'F&unctions';

                    action(PrintExt)
                    {
                        Caption = '&Print';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Print');
                        end;
                    }

                    action(PrintOSDExt)
                    {
                        Caption = 'Print OS & D';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Print OS & D');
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

                    action(PrintColumbiaShipmentExt)
                    {
                        Caption = 'Print Columbia Shipment';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Print Columbia Shipment');
                        end;
                    }
                }
            }
        }
    }
}