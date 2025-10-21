page 50071 "Customer Ordering Frquency 2"
{
    PageType = List;
    SourceTable = "Customer Ordering Frquency 2";
    ApplicationArea = All;
    Caption = 'Customer Ordering Frquency 2';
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
                field("Customer Order Frequency"; Rec."Customer Order Frequency")
                { ApplicationArea = All; ToolTip = 'Customer order frequency.'; }
                field(LastInvoiceDate; Rec.LastInvoiceDate) { ApplicationArea = All; Caption = 'Last Invoice Date'; ToolTip = 'Date of the most recent invoice.'; }
                field(LastInvoiceAmount; Rec.LastInvoiceAmount) { ApplicationArea = All; Caption = 'Last Invoice Amount'; ToolTip = 'Amount of the most recent invoice.'; }
                field(LastInvoiceNo; Rec.LastInvoiceNo) { ApplicationArea = All; Caption = 'Last Invoice No.'; ToolTip = 'Number of the most recent invoice.'; }
                field("SO Exists"; Rec."SO Exists") { ApplicationArea = All; Caption = 'SO Exists'; ToolTip = 'Indicates whether an open sales order exists.'; }
                field(YTD; Rec.YTD) { ApplicationArea = All; Caption = 'YTD by Brand'; ToolTip = 'Year-to-date sales by brand.'; }
                field("Salesperson Code"; Rec."Salesperson Code") { ApplicationArea = All; ToolTip = 'Salesperson responsible.'; }
                field("Responsibility Center"; Rec."Responsibility Center") { ApplicationArea = All; ToolTip = 'Responsibility center.'; }
            }
        }
    }
}