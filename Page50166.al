page 50166 "Promo Code Lookup" //50166
{
    PageType = List;
    SourceTable = "Promo Code"; // table 50035
    Caption = 'Promo Code Lookup';
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false; // typical for lookup pages
    // DataCaptionFields = Code, Description; // optional

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Discount; Rec.Discount) { ApplicationArea = All; }
                field("Discount Type"; Rec."Discount Type") { ApplicationArea = All; }
                field("Account No."; Rec."Account No.") { ApplicationArea = All; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
            }
        }
    }
}








