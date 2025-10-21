pageextension 50166 "Promo Code Lookup Ext" extends "Promo Code Lookup" //50166
{
    actions
    {
        addlast(Processing)
        {
            action(FilterActiveToday)
            {
                Caption = 'Show Active Today';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    // Active if Start Date <= today and End Date >= today (or blank)
                    Rec.SetFilter("Start Date", '..%1', WorkDate());
                    Rec.SetFilter("End Date", '%1|%2..', 0D, WorkDate());
                    CurrPage.Update(false);
                end;
            }

            action(ClearLookupFilters)
            {
                Caption = 'Clear Filters';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Reset();            // clears filters, keys, and marks
                    CurrPage.Update(false);
                end;
            }
        }
    }
}