page 50380 "TF President Role Center 2" //50080
{
    PageType = RoleCenter;
    Caption = 'TF President Role Center 2';
    ApplicationArea = All;

    layout
    {
        area(rolecenter)
        {
            // ======= Group 1 =======
            group(Group1)
            {
                part(AccScheduleRolePart; "Acc. Schedule Role Part")
                {
                    ApplicationArea = All;
                }
                part(AgedARTotals; "Aged AR Totals")
                {
                    ApplicationArea = All;
                }
                part(SalesReturns; "Sales Returns")
                {
                    ApplicationArea = All;
                }
                part(AgedAPTotals; "Aged AP Totals")
                {
                    ApplicationArea = All;
                }
                part(SalesAVG; "Sales AVG")
                {
                    ApplicationArea = All;
                }
            }

            // ======= Group 2 =======
            group(Group2)
            {
                part(SalesSummaryTotals; "Sales Summary Totals")
                {
                    ApplicationArea = All;
                }
                part(SalesSummary; "Sales Summary")
                {
                    ApplicationArea = All;
                }
                part(SalesShipmentTotalsMonth; "Sales Shipment Totals / Month")
                {
                    ApplicationArea = All; // <- your Page 50124 from earlier
                }
                part(SalesShipmentTotals; "Sales Shipment Totals")
                {
                    ApplicationArea = All;
                }
                part(SalesShipments; "Sales Shipments")
                {
                    ApplicationArea = All;
                }
                part(BrandShipmentPart; "Brand Shipment Part")
                {
                    ApplicationArea = All;
                    Caption = 'Brand Shipment'; // optional caption override
                }
                part(DollarSalesByCustomerGoal; "Dollar Sales by Customer Goal")
                {
                    ApplicationArea = All;
                }
                part(CustomerGoalBySalesperson; "Customer Goal By Salesperson")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}