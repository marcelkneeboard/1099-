pageextension 50168 "Promo Items Ext" extends "Promo Items" //50161
{
    actions
    {
        addlast(Processing)
        {
            action(QuickFilterActivePromos)
            {
                Caption = 'Show Active Today';
                ApplicationArea = All;

                trigger OnAction()
                var
                    TodayDate: Date;
                begin
                    TodayDate := Today();

                    // Clear any prior filters on these fields
                    Rec.SetRange("Promo Start Date");
                    Rec.SetRange("Promo End Date");

                    // Active today: Start <= today AND End >= today
                    Rec.SetFilter("Promo Start Date", '..%1', TodayDate);
                    Rec.SetFilter("Promo End Date", '%1..', TodayDate);

                    CurrPage.Update(false);
                end;
            }

            action(ResetView)
            {
                Caption = 'Reset View';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Reset();           // clears filters, keys, etc.
                    CurrPage.Update(false);
                end;
            }
        }
    }
}