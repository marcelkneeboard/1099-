page 50165 "Promo Items SubPage" //50165
{
    PageType = ListPart;
    SourceTable = "Promo Line";
    ApplicationArea = All;
    Caption = 'Promo Items';
    DelayedInsert = true; // smoother line entry when used as a subpage

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Type; Rec.Type) { ApplicationArea = All; }
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Filtered; Rec.Filtered) { ApplicationArea = All; }
            }
        }
    }
}