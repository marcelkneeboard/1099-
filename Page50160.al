page 50160 "Promo Code" //50160
{
    PageType = Card;
    SourceTable = "Promo Code"; // Table 50035
    ApplicationArea = All;
    Caption = 'Promo Code';

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Account No."; Rec."Account No.") { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("Discount Type"; Rec."Discount Type") { ApplicationArea = All; }
                field(Discount; Rec.Discount) { ApplicationArea = All; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
                field("Delivered By"; Rec."Delivered By") { ApplicationArea = All; }
                field("Valid for Qty. of Orders"; Rec."Valid for Qty. of Orders") { ApplicationArea = All; }
                field("Minimum Quantity"; Rec."Minimum Quantity") { ApplicationArea = All; }
                field("Minimum Quantity Per"; Rec."Minimum Quantity Per") { ApplicationArea = All; }
                field("Increment Quantity"; Rec."Increment Quantity") { ApplicationArea = All; }
                field("Free Quantity Per Increment"; Rec."Free Quantity Per Increment") { ApplicationArea = All; }
                field("Promo Item No."; Rec."Promo Item No.") { ApplicationArea = All; }
                field("Allow Multiples"; Rec."Allow Multiples") { ApplicationArea = All; }
            }

            // You can keep the part here if you already have "Promo Items SubPage" created
            // Otherwise, comment it out or remove it until you create that subpage.

        }
    }
}