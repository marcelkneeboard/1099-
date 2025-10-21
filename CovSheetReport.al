report 50035 "Cover Sheets" //50035
{
    Caption = 'Cover Sheets';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = false;
    // choose ONE layout you’ll actually provide:
    // DefaultLayout = RDLC; 
    RDLCLayout = 'src/reports/CoverSheets.rdlc';

    // ProcessingOnly keeps it compile-ready without needing a layout file yet.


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