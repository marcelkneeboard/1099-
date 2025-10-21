page 50152 "Country Reg. Customer Detail" //50152
{
    PageType = ListPart;
    SourceTable = "Country Reg. Customer Detail";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Country Reg. Customer Detail';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Select; Rec.Select) { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Titular; Rec.Titular) { ApplicationArea = All; }
                field("Receipt No."; Rec."Receipt No.") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Update)
            {
                ApplicationArea = All;
                Caption = 'Update';
                Image = Refresh;
                trigger OnAction()
                begin
                    Message('Update executed for %1 / %2', Rec.Type, Rec."No.");
                end;
            }
        }
    }
}