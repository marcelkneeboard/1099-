page 50001 "Consignee Card" //50000
{
    PageType = Card;
    SourceTable = "Consignee";
    Caption = 'Consignee Card';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field(Address; Rec.Address) { ApplicationArea = All; }
                field("Post Code"; Rec."Post Code") { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
                field(Country; Rec.Country) { ApplicationArea = All; }
                field("Shipment Contact Phone No."; Rec."Shipment Contact Phone No.") { ApplicationArea = All; }
            }
        }
    }
}