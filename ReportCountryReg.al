report 50007 "Create Country Registration" //50007
{
    Caption = 'Create Country Registration';
    UsageCategory = Tasks;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Item Category Code";

            dataitem(CountryRegion; "Country/Region")
            {
                RequestFilterFields = Code;
            }

            trigger OnAfterGetRecord()
            var
                CountryRec: Record "Country/Region";
            begin
                CountryRec.Reset();
                CountryRec.CopyFilters(CountryRegion);

                if not CountryRec.FindSet() then
                    exit;

                repeat
                    EnsureCountryRegistration(Item, CountryRec);
                until CountryRec.Next() = 0;
            end;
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
                    field(DryRun; DryRun)
                    {
                        ApplicationArea = All;
                        Caption = 'Dry Run (no inserts)';
                        ToolTip = 'Simulate the creation and show how many records would be inserted/updated without writing any data.';
                    }
                    field(ReplaceIfExists; ReplaceIfExists)
                    {
                        ApplicationArea = All;
                        Caption = 'Replace if exists';
                        ToolTip = 'If enabled, existing Country Registration entries may be updated instead of skipped.';
                    }
                }
            }
        }
        actions { }
    }

    trigger OnPreReport()
    begin
        InsertedCount := 0;
        SkippedCount := 0;
        UpdatedCount := 0;
    end;

    trigger OnPostReport()
    begin
        Message(MsgLbl, InsertedCount, SkippedCount, UpdatedCount);
    end;

    var
        // Change this to your actual custom table name if different:
        CountryReg: Record "Country Registration";

        DryRun: Boolean;
        ReplaceIfExists: Boolean;

        InsertedCount: Integer;
        SkippedCount: Integer;
        UpdatedCount: Integer;

        MsgLbl: Label 'Country Registration creation finished.\nInserted: %1\nSkipped (already existed): %2\nUpdated: %3',
            Comment = 'Summary message after processing';

    local procedure EnsureCountryRegistration(ItemRec: Record Item; CountryRec: Record "Country/Region")
    var
        Exists: Boolean;
        Modified: Boolean;
    begin
        // --- Key assumed: "Item No." + "Country Code"
        CountryReg.Reset();
        CountryReg.SetRange("Item No.", ItemRec."No.");
        CountryReg.SetRange("Country Code", CountryRec.Code);
        Exists := CountryReg.FindFirst();

        if not Exists then begin
            if DryRun then begin
                InsertedCount += 1;
                exit;
            end;

            CountryReg.Init();
            CountryReg.Validate("Item No.", ItemRec."No.");
            CountryReg.Validate("Country Code", CountryRec.Code);

            // Optional audit fields if present:
            // CountryReg.Validate("Created By", UserId());
            // CountryReg.Validate("Created At", CurrentDateTime());

            CountryReg.Insert(true);
            InsertedCount += 1;
            exit;
        end;

        // Exists already
        if not ReplaceIfExists then begin
            SkippedCount += 1;
            exit;
        end;

        // Example placeholder for updates
        // if CountryReg."Some Field" <> NewValue then begin
        //     CountryReg.Validate("Some Field", NewValue);
        //     Modified := true;
        // end;

        if DryRun then begin
            if Modified then
                UpdatedCount += 1
            else
                SkippedCount += 1;
            exit;
        end;

        if Modified then begin
            CountryReg.Modify(true);
            UpdatedCount += 1;
        end else
            SkippedCount += 1;
    end;
}