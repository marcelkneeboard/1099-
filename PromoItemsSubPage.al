pageextension 50165 "Promo Items SubPage Ext" extends "Promo Items SubPage" //50161
{
    actions
    {
        addlast(Processing)
        {
            action(ShowFilteredOnly)
            {
                Caption = 'Show Filtered Only';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    // Show only rows where Filtered = true
                    Rec.SetRange(Filtered, true);
                    CurrPage.Update(false);
                end;
            }

            action(ResetView)
            {
                Caption = 'Reset View';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    // Clear any filters and refresh
                    Rec.SetRange(Filtered); // removes the range on the boolean
                    Rec.Reset();            // clear all other filters/sorts
                    CurrPage.Update(false);
                end;
            }
        }
    }
}