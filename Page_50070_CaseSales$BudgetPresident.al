page 50070 "Case Sales$ Budget President"
{
    PageType = List;
    SourceTable = "Case Sales Budget President";
    ApplicationArea = All;
    Caption = 'Case Sales$ Budget President';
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
                field("Salesperson Code"; Rec."Salesperson Code") { ApplicationArea = All; ToolTip = 'Salesperson responsible.'; }
                field("YTD Sales"; Rec."YTD Sales") { ApplicationArea = All; Caption = 'YTD'; ToolTip = 'Year-to-date sales.'; }
                field("Last Year Sales"; Rec."Last Year Sales") { ApplicationArea = All; Caption = 'LYTD'; ToolTip = 'Last year sales (same period).'; }
                field(AmountChange; Rec.AmountChange) { ApplicationArea = All; Caption = 'Sales $ Change'; ToolTip = 'Sales dollars change.'; }
                field(PercentChange; Rec.PercentChange) { ApplicationArea = All; Caption = 'YTD Growth'; ToolTip = 'YTD growth as a fraction (e.g., 0.12 = 12%).'; }
                field(PlannedGrowthPercent2; Rec.PlannedGrowthPercent2) { ApplicationArea = All; Caption = 'Planned Growth'; ToolTip = 'Planned growth as a fraction.'; }
                field(Indicator2; Rec.Indicator2) { ApplicationArea = All; Caption = 'Variance'; ToolTip = 'Variance against plan or LY.'; }
                field("YTD Budget"; Rec."YTD Budget") { ApplicationArea = All; Caption = 'Total Goal'; ToolTip = 'Total goal / budget YTD.'; }
                field("Responsibility Center"; Rec."Responsibility Center") { ApplicationArea = All; ToolTip = 'Responsibility center.'; }
                field("YTD Costs"; Rec."YTD Costs") { ApplicationArea = All; ToolTip = 'Year-to-date costs.'; }
                field(Profit; Rec.Profit) { ApplicationArea = All; Caption = 'GP'; ToolTip = 'Gross profit.'; }
                field(ProfitPercent; Rec.ProfitPercent) { ApplicationArea = All; Caption = 'GP %'; ToolTip = 'Gross profit percent as a fraction (e.g., 0.35 = 35%).'; }
                field("Planned Growth Percent"; Rec."Planned Growth Percent")
                {
                    ApplicationArea = All;
                    Caption = 'Planned Growth %';
                    ToolTip = 'Planned growth percent as a fraction.';
                }
            }
        }
    }
}