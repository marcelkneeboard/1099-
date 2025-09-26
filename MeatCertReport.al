report 50016 "Meat Certificate App"
{
    Caption = 'Meat Certificate App';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    // No layout file required while you’re wiring things up
    ProcessingOnly = true;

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