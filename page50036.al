page 50371 "Region List" //50036
{
    PageType = List;
    SourceTable = "Regions"; // table 50023
    ApplicationArea = All;
    Caption = 'Regions';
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








