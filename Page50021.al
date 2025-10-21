page 50055 "Country Registration Detail" //50021
{
    PageType = List;
    SourceTable = "Country Registration Detail";
    ApplicationArea = All;
    Caption = 'Country Registration Detail';
    UsageCategory = Lists;
    // Optional – remove if no card page yet

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Country Code"; Rec."Country Code") { ApplicationArea = All; }
                field("Registration No."; Rec."Registration No.") { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Select; Rec.Select) { ApplicationArea = All; }
                field("Record ID"; Rec."Record ID") { ApplicationArea = All; Editable = false; }
                field("Description"; Rec."Description") { ApplicationArea = All; }
                field("Pack Size"; Rec."Pack Size") { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
                field("Blocked Reason Code"; Rec."Blocked Reason Code") { ApplicationArea = All; }
                field("Registration Expiration"; Rec."Registration Expiration") { ApplicationArea = All; }
                field("Trade Agreement"; Rec."Trade Agreement") { ApplicationArea = All; }
                field("Harmonized Code"; Rec."Harmonized Code") { ApplicationArea = All; }
                field("HTS Code"; Rec."HTS Code") { ApplicationArea = All; }
                field(Titular; Rec.Titular) { ApplicationArea = All; }
                field("Brand Code"; Rec."Brand Code") { ApplicationArea = All; }
                field("Receipt No."; Rec."Receipt No.") { ApplicationArea = All; }
            }
        }

        area(FactBoxes)
        {
            systempart(NotesFactBox; Notes) { ApplicationArea = All; }
            systempart(LinksFactBox; Links) { ApplicationArea = All; }
        }
    }
}