page 50398 "NAVT PO Receive Lines Subpage"
{
    PageType = ListPart;
    SourceTable = "NAVT PO Receive Line";
    ApplicationArea = All;
    Caption = 'Receive Lines';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                    begin
                        ReceiveMgt.ValidateReceiveLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Qty. to Receive"; Rec."Qty. to Receive")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Qty. Received"; Rec."Qty. Received")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                    begin
                        ReceiveMgt.ValidateReceiveLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("ASN Expected Qty."; Rec."ASN Expected Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ASN Match"; Rec."ASN Match")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lot Expiration Date"; Rec."Lot Expiration Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Shelf Life Days Remaining"; Rec."Shelf Life Days Remaining")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Expired; Rec.Expired)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Short-Dated"; Rec."Short-Dated")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Alert; Rec.Alert)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lot Split Line"; Rec."Lot Split Line")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Auto-Created Remainder"; Rec."Auto-Created Remainder")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Split Line by Lot")
            {
                ApplicationArea = All;
                Caption = 'Split Line by Lot';
                Image = NewLine;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.SplitLineByLot(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
