pageextension 50162 "Promo Codes Ext" extends "Promo Codes" //50160
{
    actions
    {
        addlast(Processing)
        {
            action(ShowActiveToday)
            {
                Caption = 'Show Active Today';
                ApplicationArea = All;

                trigger OnAction()
                var
                    TodayDate: Date;
                begin
                    TodayDate := Today();

                    // Clear prior filters on the date fields
                    Rec.SetRange("Start Date");
                    Rec.SetRange("End Date");

                    // Active today: Start <= today AND End >= today (open-ended ranges included)
                    Rec.SetFilter("Start Date", '..%1', TodayDate);
                    Rec.SetFilter("End Date", '%1..', TodayDate);

                    CurrPage.Update(false);
                end;
            }

            action(ResetView)
            {
                Caption = 'Reset View';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Reset();         // clears filters, keys, etc.
                    CurrPage.Update(false);
                end;
            }
        }
    }
}