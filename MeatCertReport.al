report 50016 "Meat Certificate App" //50016
{
    Caption = 'Meat Certificate App';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    ProcessingOnly = false;
    // If you want to ship an RDLC/Word layout in AL, add one of these:
    // DefaultLayout = RDLC;
    RDLCLayout = 'src/reports/MeatCertificate.rdlc';

    // No layout file required while you’re wiring things up


    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            // Your action passes a filtered Sales Header (Document Type + No.),
            // so this dataitem will run for the current order.
            // Add columns/triggers here later if you need processing logic.

            // Example (optional):
            // trigger OnAfterGetRecord()
            // begin
            //     // TODO: build data or call helper codeunits
            // end;
        }
    }

    requestpage
    {
        // Keep a simple request page (users can still tweak filters if run manually)
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    // Add report options here later if needed
                }
            }
        }
    }
}