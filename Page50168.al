page 50168 "Promo Line Filters" //50168
{
    PageType = List;
    SourceTable = "Promo Line Filter"; // table 50032
    ApplicationArea = All;
    Caption = 'Promo Line Filters';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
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







