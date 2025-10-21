pageextension 50762 "Countries/Regions Ext" extends "Countries/Regions" //10
{
    layout
    {
        // No layout changes. The base page already shows the fields you listed.
        // Adding fields again in a page extension would cause “Field already defined” errors.
    }

    actions
    {
        // Add the requested action group + action to a safe area
        addlast(Navigation)
        {
            group(ActGroupCountryRegion)
            {
                Caption = '&Country/Region';

                action(ActTaxRegNoFormats)
                {
                    Caption = 'Tax Reg. No. Formats';

                    trigger OnAction()
                    var
                        // TODO: If you know the actual page, set its ID/name here.
                        // For example: PageId := Page::"Tax Reg. No. Formats";
                        PageId: Integer;
                    begin
                        PageId := 0;

                        if PageId > 0 then
                            PAGE.RUN(PageId)
                        else
                            Message('A dedicated "Tax Reg. No. Formats" page is not available or not specified in this environment.');
                    end;
                }
            }
        }
    }
}