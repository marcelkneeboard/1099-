report 50011 "Certificate Of Origin" //50010
{
    Caption = 'Certificate Of Origin';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    // Keep it simple while wiring things up.
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            // Your handler already filters by Document Type + No.
            // Add columns/triggers later if you need output or processing.
            // Example:
            // column(SalesOrderNo; "No.") { Caption = 'Sales Order No.'; }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                }
            }
        }
    }
}