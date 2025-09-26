report 50035 "Cover Sheets"
{
    Caption = 'Cover Sheets';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    // ProcessingOnly keeps it compile-ready without needing a layout file yet.
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            // This will be filtered by your handler before running.
            // Add columns here if you need to output fields into a layout later.

            // Example placeholder:
            // column(SalesOrderNo; "No.")
            // {
            //     Caption = 'Sales Order No.';
            // }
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
                    // Add request options here if needed.
                }
            }
        }
    }
}