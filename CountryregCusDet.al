page 50879 "Country Reg. Customer Detail 1" //50152
{
    Caption = 'Country Reg. Customer Detail';
    PageType = ListPart;
    SourceTable = "Country Reg. Customer Detail"; // keep your actual table name here
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                // Removed: field("Record ID"; Rec."Record ID")
                // Show only fields that exist on this table
                field(Type; Rec.Type) { ApplicationArea = All; Caption = 'Type'; }
                field("No."; Rec."No.") { ApplicationArea = All; Caption = 'Customer No.'; }
                // Optional: uncomment only if these fields exist on your table
                // field(Name; Rec.Name)            { ApplicationArea = All; Caption = 'Name'; }
                // field("Country Code"; Rec."Country Code") { ApplicationArea = All; }
                // field("Registration No."; Rec."Registration No.") { ApplicationArea = All; }
            }
        }
    }
}