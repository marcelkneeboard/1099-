page 50071 "Region List"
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








