page 50399 "Brand Category List" //50001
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







