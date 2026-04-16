page 50101 "NAVT Pick Lines Subpage"
{
    PageType = ListPart;
    SourceTable = "NAVT Pick Line";
    ApplicationArea = All;
    Caption = 'Pick Lines';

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
                        PickMgt: Codeunit "NAVT Pick Management";
                    begin
                        PickMgt.ValidatePickLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Qty. to Pick"; Rec."Qty. to Pick")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Qty. Picked"; Rec."Qty. Picked")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        PickMgt: Codeunit "NAVT Pick Management";
                    begin
                        PickMgt.ValidatePickLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Available Qty."; Rec."Available Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Lot Expiration Date"; Rec."Lot Expiration Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer Shelf Life Days"; Rec."Customer Shelf Life Days")
                {
                    ApplicationArea = All;
                }
                field("Days Upon Shipment"; Rec."Days Upon Shipment")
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
                field("Manager Override Required"; Rec."Manager Override Required")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Manager Override Approved"; Rec."Manager Override Approved")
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
                field("Validation Message"; Rec."Validation Message")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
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
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.SplitLineByLot(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Remove Line")
            {
                ApplicationArea = All;
                Caption = 'Remove Line';
                Image = DeleteLine;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.RemovePickLine(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}