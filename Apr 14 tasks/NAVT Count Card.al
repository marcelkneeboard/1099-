page 50130 "NAVT Count Card"
{
    PageType = Document;
    SourceTable = "NAVT Count Header";
    ApplicationArea = All;
    Caption = 'NAVT Count Card';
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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Blind Count"; Rec."Blind Count")
                {
                    ApplicationArea = All;
                }
                field("Last Scan Input"; Rec."Last Scan Input")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        CountMgt: Codeunit "NAVT Count Mgt";
                    begin
                        CountMgt.ProcessScan(Rec);
                        CurrPage.Update(false);
                    end;
                }
                field("Count Notes"; Rec."Count Notes")
                {
                    ApplicationArea = All;
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    ApplicationArea = All;
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ApplicationArea = All;
                }
            }

            part(Lines; "NAVT Count Lines Subpage")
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
            action("Load Count Lines")
            {
                ApplicationArea = All;
                Caption = 'Load Count Lines';
                Image = GetLines;

                trigger OnAction()
                var
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.LoadCountLines(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Validate Count")
            {
                ApplicationArea = All;
                Caption = 'Validate Count';
                Image = Check;

                trigger OnAction()
                var
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.ValidateDocument(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Request Recount")
            {
                ApplicationArea = All;
                Caption = 'Request Recount';
                Image = Reopen;

                trigger OnAction()
                var
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.RequestRecount(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Approve Variances")
            {
                ApplicationArea = All;
                Caption = 'Approve Variances';
                Image = Approve;

                trigger OnAction()
                var
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.ApproveVariances(Rec."No.");
                    CurrPage.Update(false);
                end;
            }

            action("Create Adjustments")
            {
                ApplicationArea = All;
                Caption = 'Create Adjustments';
                Image = Post;

                trigger OnAction()
                var
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.CreateAdjustmentJournal(Rec."No.");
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
                    CountMgt: Codeunit "NAVT Count Mgt";
                begin
                    CountMgt.AssignCountToUser(Rec, UserId);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}