page 50975 "Country Reg. Customer Detail 2" //50152
{
    Caption = 'Country Reg. Customer Detail';
    PageType = ListPart;
    SourceTable = "CR Country Reg. Detail";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; Caption = 'Customer No.'; }
                field(Description; Rec.Description) { ApplicationArea = All; }
            }
        }
    }
}