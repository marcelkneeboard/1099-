page 50014 "Apply Promo" //50014
{
    PageType = List;
    SourceTable = "Sales Line";
    Caption = 'Apply Promo';
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(PromoQty; PromoQty)
                {
                    ApplicationArea = All;
                    Caption = 'Update Promo Qty.';
                    ToolTip = 'Enter the promo quantity you want to apply to the selected lines.';
                }
            }

            repeater(Lines)
            {
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Quantity; Rec.Quantity) { ApplicationArea = All; }
                field("Unit Price"; Rec."Unit Price") { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }

                // Uncomment if these fields exist on Sales Line in your env:
                // field("Promo Code"; Rec."Promo Code") { ApplicationArea = All; }
                // field("Promo Amount"; Rec."Promo Amount") { ApplicationArea = All; }
                // field("Promo Discount Percent"; Rec."Promo Discount Percent") { ApplicationArea = All; }
                // field("Promo Discount Type"; Rec."Promo Discount Type") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Promos)
            {
                Caption = 'Promos';
                action(ClearPromo)
                {
                    ApplicationArea = All;
                    Caption = 'Clear Promo';
                    Image = Delete; // <-- changed from Clear

                    ToolTip = 'Clear promo values from the selected lines.';

                    trigger OnAction()
                    var
                        SelRecs: Record "Sales Line";
                    begin
                        CurrPage.SetSelectionFilter(SelRecs);
                        if SelRecs.FindSet() then
                            repeat
                            // SelRecs.Validate("Promo Code", '');
                            // SelRecs.Validate("Promo Amount", 0);
                            // SelRecs.Validate("Promo Discount Percent", 0);
                            // SelRecs.Modify(true);
                            until SelRecs.Next() = 0;

                        Message('Clear Promo executed (stub). Add your own logic.');
                    end;
                }
            }
        }
    }

    var
        PromoQty: Decimal;
}