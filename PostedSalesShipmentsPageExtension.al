pageextension 50773 "Posted Sales Shipments Ext" extends "Posted Sales Shipments" //142
{
    actions
    {
        // ===== Area: Processing =====
        addlast(Processing)
        {
            group(ShipmentGrpExt)
            {
                Caption = '&Shipment';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics for Posted Sales Shipment.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments for Posted Sales Shipment.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions for Posted Sales Shipment.');
                    end;
                }

                action(CertificateOfSupplyDetailsExt)
                {
                    Caption = 'Certificate of Supply Details';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Certificate of Supply Details.');
                    end;
                }

                action(PrintCertificateOfSupplyExt)
                {
                    Caption = 'Print Certificate of Supply';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Certificate of Supply.');
                    end;
                }

                action(CertificateOfOriginExt)
                {
                    Caption = 'Certificate Of Origin';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open/Print Certificate Of Origin.');
                    end;
                }

                action(SalesShipmentHarmonizedExt)
                {
                    Caption = 'Sales Shipment Harmonized';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Run Sales Shipment Harmonized.');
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
        }

        // ===== Area: Reporting =====
        addlast(Reporting)
        {
            group(FunctionsGrpExt)
            {
                Caption = 'F&unctions';

                action(TrackPackageExt)
                {
                    Caption = '&Track Package';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Track Package for the selected shipment.');
                    end;
                }

                action(PrintExt)
                {
                    Caption = '&Print';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Posted Sales Shipment.');
                    end;
                }

                action(PrintColumbiaShipmentExt)
                {
                    Caption = 'Print Columbia Shipment';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Columbia Shipment.');
                    end;
                }

                action(NavigateExt)
                {
                    Caption = '&Navigate';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Navigate for Posted Sales Shipment.');
                    end;
                }

                action(SalesShipmentPerPackageExt)
                {
                    Caption = 'Sales - Shipment per Package';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Run "Sales - Shipment per Package".');
                    end;
                }
            }
        }

        // ===== Area: Navigation (replaces invalid Embedding) =====
        addlast(Navigation)
        {
            group(ExtraInsightsGrpExt)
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

                action(ShippingLabelsExt)
                {
                    Caption = 'Shipping Labels';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Shipping Labels.');
                    end;
                }
            }
        }
    }
}