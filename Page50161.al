page 50161 "Promo Items" //50161
{
    PageType = List;
    SourceTable = "Promo Line";
    ApplicationArea = All;
    Caption = 'Promo Items';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Promo Code"; Rec."Promo Code") { ApplicationArea = All; }
                field("Promo Description"; Rec."Promo Description") { ApplicationArea = All; }
                field(Code; Rec.Code) { ApplicationArea = All; }
                field("Lot No."; Rec."Lot No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Promo Account No."; Rec."Promo Account No.") { ApplicationArea = All; }
                field("Promo Discount Percent"; Rec."Promo Discount Percent") { ApplicationArea = All; }
                field("Promo Start Date"; Rec."Promo Start Date") { ApplicationArea = All; }
                field("Promo End Date"; Rec."Promo End Date") { ApplicationArea = All; }
            }
        }
    }
}