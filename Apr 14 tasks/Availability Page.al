page 50103 "NAVT Pick Availability"
{
    PageType = List;
    SourceTable = "NAVT Pick Avail. Buffer";
    ApplicationArea = All;
    Caption = 'Pick Availability';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                }
                field("Available Qty."; Rec."Available Qty.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}