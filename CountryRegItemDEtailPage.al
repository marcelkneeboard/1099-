page 50151 "Country Reg. Item Detail" //50151
{
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = Item;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                { ApplicationArea = All; }
            }
        }
    }
}