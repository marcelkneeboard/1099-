page 50131 "NAVT Count Lines Subpage"
{
    PageType = ListPart;
    SourceTable = "NAVT Count Line";
    ApplicationArea = All;
    Caption = 'Count Lines';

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
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        CountMgt: Codeunit "NAVT Count Mgt";
                    begin
                        CountMgt.ValidateCountLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field(Barcode; Rec.Barcode)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Expected Qty."; Rec."Expected Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Counted Qty."; Rec."Counted Qty.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        CountMgt: Codeunit "NAVT Count Mgt";
                    begin
                        CountMgt.ValidateCountLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Recount Qty."; Rec."Recount Qty.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        CountMgt: Codeunit "NAVT Count Mgt";
                    begin
                        CountMgt.ValidateCountLine(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Final Count Qty."; Rec."Final Count Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Variance Qty."; Rec."Variance Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Variance %"; Rec."Variance %")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Threshold Exceeded"; Rec."Threshold Exceeded")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Approval Required"; Rec."Approval Required")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Recount Required"; Rec."Recount Required")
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
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.SplitLineByLot(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}