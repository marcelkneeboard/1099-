page 50872 "Purchase Order Allocation List" //50115
{
    PageType = List;
    SourceTable = "Sales Line History"; // table 50039
    ApplicationArea = All;
    Caption = 'Purchase Order Allocation';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type") { ApplicationArea = All; }
                field("Document No."; Rec."Document No.") { ApplicationArea = All; }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        UpdateSellToName();
                    end;
                }
                field(SellToName; SellToName)
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                    Editable = false;
                }
                field("Line No."; Rec."Line No.") { ApplicationArea = All; }
                field(Brand; Rec.Brand) { ApplicationArea = All; } // 51005
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Pack Size"; Rec."Pack Size") { ApplicationArea = All; } // 51007
                field("Location Code"; Rec."Location Code") { ApplicationArea = All; }
                field("Shipment Date"; Rec."Shipment Date") { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; } // 1300
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Unit of Measure"; Rec."Unit of Measure") { ApplicationArea = All; }
                field(Quantity; Rec.Quantity) { ApplicationArea = All; }
                field("Qty. to Invoice"; Rec."Qty. to Invoice") { ApplicationArea = All; }
                field("Qty. to Ship"; Rec."Qty. to Ship") { ApplicationArea = All; }
                field("Unit Price"; Rec."Unit Price") { ApplicationArea = All; }
                field("Quantity Shipped"; Rec."Quantity Shipped") { ApplicationArea = All; }
                field("Quantity Invoiced"; Rec."Quantity Invoiced") { ApplicationArea = All; }

                field("Special Order Purchase No."; Rec."Special Order Purchase No.") { ApplicationArea = All; }
                field("Special Order Purch. Line No."; Rec."Special Order Purch. Line No.") { ApplicationArea = All; }
                field("Vendor Item No."; Rec."Vendor Item No.") { ApplicationArea = All; }
                field("PO Qty. Ordered"; Rec."PO Qty. Ordered") { ApplicationArea = All; }
                field("PO Qty. Received"; Rec."PO Qty. Received") { ApplicationArea = All; }
                field("Purchase Order No."; Rec."Purchase Order No.") { ApplicationArea = All; }
                field("Purch. Order Line No."; Rec."Purch. Order Line No.") { ApplicationArea = All; }
                field("PO Original Quantity"; Rec."PO Original Quantity") { ApplicationArea = All; }
                field("Original Quantity"; Rec."SO Original Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'SO Original Quantity';
                }

                field("Lot No."; Rec."Lot No.") { ApplicationArea = All; }
                field("Customer Guar. Shelf Life"; Rec."Customer Guar. Shelf Life") { ApplicationArea = All; } // DateFormula
                field("Vendor Guar. Shelf Life"; Rec."Vendor Guar. Shelf Life") { ApplicationArea = All; }     // DateFormula
                field("Remaining Vendor Shelf Life"; Rec."Remaining Vendor Shelf Life") { ApplicationArea = All; }
                field("Remaining Customer Shelf Life"; Rec."Remaining Customer Shelf Life") { ApplicationArea = All; }

                field("Purch. Rcpt. No."; Rec."Purch. Rcpt. No.") { ApplicationArea = All; }
                field("Purch. Rcpt. Line No."; Rec."Purch. Rcpt. Line No.") { ApplicationArea = All; }

                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Caption = 'Unit Cost ($)';
                }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                    Caption = 'Amount Including Tax';
                }
                field("Gross Weight"; Rec."Gross Weight") { ApplicationArea = All; }
                field("Net Weight"; Rec."Net Weight") { ApplicationArea = All; }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateSellToName();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateSellToName();
    end;

    local procedure UpdateSellToName()
    var
        Cust: Record Customer;
    begin
        Clear(SellToName);
        if Cust.Get(Rec."Sell-to Customer No.") then
            SellToName := Cust.Name;
    end;

    var
        SellToName: Text[100];
}