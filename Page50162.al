page 50162 "Promo Codes" //50162
{
    PageType = List;
    SourceTable = "Promo Code";
    ApplicationArea = All;
    Caption = 'Promo Codes';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Account No."; Rec."Account No.") { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("Discount Type"; Rec."Discount Type") { ApplicationArea = All; }
                field(Discount; Rec.Discount) { ApplicationArea = All; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
                field("Shipment Days"; Rec."Shipment Days") { ApplicationArea = All; }
                field("Minimum Quantity"; Rec."Minimum Quantity") { ApplicationArea = All; }
            }
        }
    }
}