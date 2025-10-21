page 50560 "Country Reg. Item Detail 5" //50151
{
    Caption = 'Country Reg. Item Detail';
    PageType = ListPart;
    SourceTable = "CR Country Reg. Detail";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; Caption = 'Item No.'; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { ApplicationArea = All; Caption = 'UOM'; }
            }
        }
    }
}