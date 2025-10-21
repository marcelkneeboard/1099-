pageextension 50160 "Promo Code Ext" extends "Promo Code" //50160
{
    // If your base page name is different (e.g., 50160 "promo code"),
    // change the extends target string accordingly.

    actions
    {
        // Add a new action without depending on existing action groups
        addlast(Processing)
        {
            action(ExportPromo)
            {
                ApplicationArea = All;
                Caption = 'Export Promo';
                Image = Export;

                trigger OnAction()
                begin
                    Message('Export Promo - placeholder action for %1', Rec.Code);
                end;
            }
        }
    }
}