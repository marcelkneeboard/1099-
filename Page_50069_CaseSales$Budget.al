page 50069 "Case Sales$ Budget"
{
    PageType = List;
    SourceTable = "Case Sales Budget";
    ApplicationArea = All;
    Caption = 'Case Sales$ Budget';
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Caption = 'Group';

                field("Customer No."; Rec."Customer No.") { ApplicationArea = All; ToolTip = 'Customer number.'; }
                field("Customer Name"; Rec."Customer Name") { ApplicationArea = All; ToolTip = 'Customer name.'; }
                field("YTD Sales"; Rec."YTD Sales") { ApplicationArea = All; ToolTip = 'Year-to-date sales.'; }
                field("YTD Budget"; Rec."YTD Budget") { ApplicationArea = All; ToolTip = 'Year-to-date budget.'; }
                field(AmountChange; Rec.AmountChange) { ApplicationArea = All; Caption = 'Sales $ Change'; ToolTip = 'Sales dollars change (Sales - Budget).'; }
                field(PercentChange; Rec.PercentChange) { ApplicationArea = All; Caption = '% Change'; ToolTip = 'Percent change (e.g., 0.12 = 12%).'; }
                field("Salesperson Code"; Rec."Salesperson Code") { ApplicationArea = All; ToolTip = 'Salesperson responsible.'; }
                field("Responsibility Center"; Rec."Responsibility Center") { ApplicationArea = All; ToolTip = 'Responsibility center.'; }
            }
        }
    }
}