report 50045 "Sales Order AMS Certificate" //50045
{
    Caption = 'Sales Order AMS Certificate';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true; // remove later when you add a layout

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            // Your handler filters by Document Type + No. before running.
            // Add columns/triggers when you create a layout.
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