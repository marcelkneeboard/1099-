page 50000 "Consignee List" //50000
{
    PageType = List;
    SourceTable = "Consignee";
    Caption = 'Consignee';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Consignee Card";

    layout
    {
        area(content)
        {
            repeater(Group)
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