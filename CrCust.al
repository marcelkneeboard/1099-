page 50007 "CR Customers Part" //21
{
    Caption = 'Customers';
    PageType = ListPart;
    SourceTable = Customer;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Customer Price Group"; Rec."Customer Price Group") { ApplicationArea = All; }
            }
        }
    }
}