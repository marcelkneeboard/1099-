page 50121 "Country Reg. Item List" //50151
{
    PageType = List;
    SourceTable = "Country Registration"; // point to your table
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Country Reg. Item List';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Country Code"; Rec."Country Code") { ApplicationArea = All; }
                field("Registration No."; Rec."Registration No.") { ApplicationArea = All; }
                field("Registration Expiration"; Rec."Registration Expiration") { ApplicationArea = All; }

                // Add these ONLY if your table actually has them:
                // field("Trade Agreement"; Rec."Trade Agreement") { ApplicationArea = All; }
                // field("Harmonized Code"; Rec."Harmonized Code") { ApplicationArea = All; }
                // field("Preference Criterion"; Rec."Preference Criterion") { ApplicationArea = All; }
                // field("Receipt No. 1"; Rec."Receipt No. 1") { ApplicationArea = All; }
                // ...
                // field("Receipt No. 10"; Rec."Receipt No. 10") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateExcelSheet)
            {
                Caption = 'Create Excel Sheet';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('Implement export here (Excel Buffer or Open in Excel).');
                end;
            }
        }
    }
}