page 50376 "Order Off-Invoice Allowances" //37002052
{
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Sales Off-Inv. Allow. Line";
    UsageCategory = None;
    Editable = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            group(Control1900000001)
            {
                Caption = '<Control1900000001>';

                repeater(Control37002000)
                {
                    Caption = '<Control37002000>';

                    field("Allowance Code"; Rec."Allowance Code") { Caption = '<Allowance Code>'; ApplicationArea = All; }
                    field(Description; Rec.Description) { Caption = '<Description>'; ApplicationArea = All; }
                    field("Grant Allowance"; Rec."Grant Allowance") { Caption = '<Grant Allowance>'; ApplicationArea = All; }
                    field(Control37002002; Rec.Allowance) { Caption = 'Allowance'; ApplicationArea = All; }
                    field("Allowance Amount"; Rec."Allowance Amount")
                    {
                        Caption = '<Allowace Amount>'; // keep legacy caption text if desired
                        ApplicationArea = All;
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }

    var
        SalesHeaderCtx: Record "Sales Header";

    procedure SetSalesHeader(var SalesHeader: Record "Sales Header")
    begin
        SalesHeaderCtx := SalesHeader;
    end;

    trigger OnOpenPage()
    begin
        if SalesHeaderCtx."No." <> '' then begin
            Rec.SetRange("Document Type", SalesHeaderCtx."Document Type");
            Rec.SetRange("Document No.", SalesHeaderCtx."No.");
        end;
    end;
}