pageextension 50261 "SalesOrderList Ext" extends "Sales Order List" //9305
{
    Caption = 'Sales Order List (Ext)';

    actions
    {
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Open Customer Card")
                {
                    ApplicationArea = All;
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the Sell-to Customer Card for the selected order.';
                    RunObject = Page "Customer Card";
                    RunPageLink = "No." = FIELD("Sell-to Customer No.");
                }

                action("Sales Lines")
                {
                    ApplicationArea = All;
                    // Image removed (Lines is not a valid image)
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show sales lines for this order.';
                    RunObject = Page "Sales Lines";
                    RunPageLink =
                        "Document Type" = CONST(Order),
                        "Document No." = FIELD("No.");
                }

                action("Posted Shipments (this Order)")
                {
                    ApplicationArea = All;
                    Image = Shipment;
                    Promoted = false;
                    ToolTip = 'Open Posted Sales Shipments filtered to this order.';
                    RunObject = Page "Posted Sales Shipments";
                    RunPageLink = "Order No." = FIELD("No.");
                }

                action("Posted Invoices (this Order)")
                {
                    ApplicationArea = All;
                    Image = SalesInvoice;
                    Promoted = false;
                    ToolTip = 'Open Posted Sales Invoices filtered to this order.';
                    RunObject = Page "Posted Sales Invoices";
                    RunPageLink = "Order No." = FIELD("No.");
                }

                action("Navigate")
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