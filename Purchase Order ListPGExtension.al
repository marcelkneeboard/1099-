pageextension 50262 "PurchaseOrderList Ext" extends "Purchase Order List" //9307
{
    Caption = 'Purchase Order List (Ext)';

    actions
    {
        addlast(processing)
        {
            group(Related)
            {
                Caption = 'Related';

                action("Open Vendor Card")
                {
                    ApplicationArea = All;
                    Image = Vendor;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the Buy-from Vendor Card for the selected order.';
                    RunObject = Page "Vendor Card";
                    RunPageLink = "No." = FIELD("Buy-from Vendor No.");
                }

                action("Purchase Lines")
                {
                    ApplicationArea = All;
                    // (No Image set to avoid invalid values)
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show purchase lines for this order.';
                    RunObject = Page "Purchase Lines";
                    RunPageLink =
                        "Document Type" = CONST(Order),
                        "Document No." = FIELD("No.");
                }

                action("Posted Receipts (this Order)")
                {
                    ApplicationArea = All;
                    Image = Receipt;
                    Promoted = false;
                    ToolTip = 'Open Posted Purchase Receipts filtered to this order.';
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "Order No." = FIELD("No.");
                }

                action("Posted Invoices (this Order)")
                {
                    ApplicationArea = All;
                    Image = Invoice;
                    Promoted = false;
                    ToolTip = 'Open Posted Purchase Invoices filtered to this order.';
                    RunObject = Page "Posted Purchase Invoices";
                    RunPageLink = "Order No." = FIELD("No.");
                }

                action(Navigate)
                {
                    ApplicationArea = All;
                    Image = Navigate;
                    Promoted = false;
                    ToolTip = 'Open Navigate for the selected order.';
                    RunObject = Page Navigate;
                    RunPageLink =
                        "Document No." = FIELD("No."),
                        "Posting Date" = FIELD("Posting Date");
                }
            }
        }
    }
}