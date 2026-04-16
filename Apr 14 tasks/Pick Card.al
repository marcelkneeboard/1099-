page 50100 "NAVT Pick Card"
{
    PageType = Document;
    SourceTable = "NAVT Pick Header";
    ApplicationArea = All;
    Caption = 'Pick Card';
    UsageCategory = Documents;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Picker Notes"; Rec."Picker Notes")
                {
                    ApplicationArea = All;
                }
            }

            part(Lines; "NAVT Pick Lines Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Load Order Lines")
            {
                ApplicationArea = All;
                Caption = 'Load Order Lines';
                Image = GetLines;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.LoadOrderLines(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Validate Picking")
            {
                ApplicationArea = All;
                Caption = 'Validate Picking';
                Image = Check;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.ValidateDocument(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Write Back to Sales Order")
            {
                ApplicationArea = All;
                Caption = 'Write Back to Sales Order';
                Image = Post;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.WriteBackToSalesOrder(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Assign to Me")
            {
                ApplicationArea = All;
                Caption = 'Assign to Me';
                Image = User;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.AssignPickToUser(Rec, UserId);
                    CurrPage.Update(false);
                end;
            }

            action("Approve Shelf Life Override")
            {
                ApplicationArea = All;
                Caption = 'Approve Shelf Life Override';
                Image = Approve;

                trigger OnAction()
                var
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickMgt.ApproveOverrideForDocument(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("View Availability")
            {
                ApplicationArea = All;
                Caption = 'View Availability';
                Image = ItemAvailability;

                trigger OnAction()
                var
                    PickLine: Record "NAVT Pick Line";
                    PickMgt: Codeunit "NAVT Pick Management";
                begin
                    PickLine.SetRange("Document No.", Rec."No.");
                    if PickLine.FindFirst() then
                        PickMgt.ShowAvailability(PickLine."Item No.", PickLine."Variant Code", PickLine."Location Code");
                end;
            }
        }
    }
}