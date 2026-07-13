page 50722 "NAVT PO Receive Card"
{
    PageType = Document;
    SourceTable = "NAVT PO Receive Header";
    ApplicationArea = All;
    Caption = 'PO Receive Card';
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
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ASN No."; Rec."ASN No.")
                {
                    ApplicationArea = All;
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
                field("Receiver Notes"; Rec."Receiver Notes")
                {
                    ApplicationArea = All;
                }
            }

            part(Lines; "NAVT PO Receive Lines Subpage")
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
            action("Load PO Lines")
            {
                ApplicationArea = All;
                Caption = 'Load PO Lines';
                Image = GetLines;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.LoadPurchaseLines(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Load ASN Comparison")
            {
                ApplicationArea = All;
                Caption = 'Load ASN Comparison';
                Image = Check;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.LoadASNComparison(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Validate Receiving")
            {
                ApplicationArea = All;
                Caption = 'Validate Receiving';
                Image = Check;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.ValidateDocument(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Finalize Receiving")
            {
                ApplicationArea = All;
                Caption = 'Finalize Receiving';
                Image = Post;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.FinalizeReceiving(Rec."No.");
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
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                begin
                    ReceiveMgt.AssignReceiveToUser(Rec, UserId);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}