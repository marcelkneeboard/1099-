page 50069 "Brand Category List"
{
    PageType = List;
    SourceTable = "Brand Category";
    ApplicationArea = All;
    Caption = 'Brand Category';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
            }
        }
    }
}







