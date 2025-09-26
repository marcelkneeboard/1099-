page 50698 "Country Reg. Item Detail 1"
{
    Caption = 'Country Reg. Item Detail';
    PageType = ListPart;
    SourceTable = "Country Registration Detail"; // <-- set to your actual detail table name if different
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Country Code"; Rec."Country Code") { ApplicationArea = All; }
                field("Registration No."; Rec."Registration No.") { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("No."; Rec."No.") { ApplicationArea = All; Caption = 'Item No.'; }
                // Add any additional fields you show today (e.g., Description, UOM)
            }
        }
    }
}