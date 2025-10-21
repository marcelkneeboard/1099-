page 50072 "Brand Sales By Cust Part2"
{
    PageType = List;
    SourceTable = "Brand Sales By Cust Part2";
    ApplicationArea = All;
    Caption = 'Brand Sales By Cust Part2';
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
                field("Brand Code"; Rec."Brand Code") { ApplicationArea = All; ToolTip = 'Brand code.'; }
                field(YTD; Rec.YTD) { ApplicationArea = All; Caption = 'YTD'; ToolTip = 'Year-to-date amount.'; }
                field("Last Year"; Rec."Last Year") { ApplicationArea = All; Caption = 'Last Year'; ToolTip = 'Amount for the prior year period.'; }
                field(AmountChange; Rec.AmountChange) { ApplicationArea = All; Caption = 'Qty Change'; ToolTip = 'Quantity/amount change.'; }
                field(PercentChange; Rec.PercentChange) { ApplicationArea = All; Caption = '% Change'; ToolTip = 'Percent change as a fraction (0.12 = 12%).'; }
                field(LTY; Rec.LTY) { ApplicationArea = All; Caption = 'LYTQ'; ToolTip = 'Last year to quarter (or your intended LTY metric).'; }
                field("Salesperson Code"; Rec."Salesperson Code") { ApplicationArea = All; ToolTip = 'Salesperson responsible.'; }
                field("Responsibility Center"; Rec."Responsibility Center") { ApplicationArea = All; ToolTip = 'Responsibility center.'; }
            }
        }
    }
}