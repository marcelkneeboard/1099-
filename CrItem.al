page 50006 "CR Items Part" //30
{
    Caption = 'Items';
    PageType = ListPart;
    SourceTable = Item;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Base Unit of Measure"; Rec."Base Unit of Measure") { ApplicationArea = All; Caption = 'UOM'; }
            }
        }
    }
}