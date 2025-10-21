page 50167 "Promo Code Line Filters" //50167
{
    PageType = List;
    SourceTable = "Promo Line Filter";
    ApplicationArea = All;
    Caption = 'Promo Code Line Filters';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Promo Code"; Rec."Promo Code") { ApplicationArea = All; }
                field("Promo Line Type"; Rec."Promo Line Type") { ApplicationArea = All; }
                field("Promo Line Code"; Rec."Promo Line Code") { ApplicationArea = All; }
                field(Action; Rec.Action) { ApplicationArea = All; }
                field(Code; Rec.Code) { ApplicationArea = All; }
            }
        }
    }
}








