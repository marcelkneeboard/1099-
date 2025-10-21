page 50080 "Promo Code List" //50160
{
    Caption = 'Promo Codes';
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Promo Code";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec."Code") { ApplicationArea = All; }
                field(Description; Rec."Description") { ApplicationArea = All; }
                field(DiscountType; Rec."Discount Type") { ApplicationArea = All; Caption = 'Discount Type'; }
                field(Discount; Rec."Discount") { ApplicationArea = All; Caption = 'Discount'; }
                field(StartDate; Rec."Start Date") { ApplicationArea = All; Caption = 'Start Date'; }
                field(EndDate; Rec."End Date") { ApplicationArea = All; Caption = 'End Date'; }
                // Removed "Item No." and "Customer No." because they don't exist in your table.
            }
        }
    }

    // Keep a no-op setter so your handler can stay the same if you want
    var
        SalesHeaderCtx: Record "Sales Header";

    procedure SetSalesHeader(var SalesHeader: Record "Sales Header")
    begin
        SalesHeaderCtx := SalesHeader;
    end;

    trigger OnOpenPage()
    begin
        // No filtering on Customer since the table doesn't have "Customer No."
    end;
}