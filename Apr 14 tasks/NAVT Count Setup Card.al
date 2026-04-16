page 50132 "NAVT Count Setup Card"
{
    PageType = Card;
    SourceTable = "NAVT Count Setup";
    ApplicationArea = All;
    Caption = 'NAVT Count Setup';
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Primary Key"; Rec."Primary Key")
                {
                    ApplicationArea = All;
                }
                field("Variance Qty Threshold"; Rec."Variance Qty Threshold")
                {
                    ApplicationArea = All;
                }
                field("Variance % Threshold"; Rec."Variance % Threshold")
                {
                    ApplicationArea = All;
                }
                field("Recount Qty Threshold"; Rec."Recount Qty Threshold")
                {
                    ApplicationArea = All;
                }
                field("Approver User ID"; Rec."Approver User ID")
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
                field("Min Shelf Life Days"; Rec."Min Shelf Life Days")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}