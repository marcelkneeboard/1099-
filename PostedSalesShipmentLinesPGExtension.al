pageextension 50180 "PstdSalesShptLines Ext" extends "Posted Sales Shipment Lines" //525
{
    Caption = 'Posted Sales Shipment Lines (Ext)';

    actions
    {
        // Put our actions at the end of the Processing tab
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Sales Shipment")
                {
                    ApplicationArea = All;
                    Image = Shipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the posted sales shipment for this line.';

                    RunObject = Page "Posted Sales Shipment";
                    RunPageLink = "No." = FIELD("Document No.");
                }

                action("Item Card")
                {
                    ApplicationArea = All;
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the item card.';

                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item ledger entries filtered by item/variant/location.';

                    RunObject = Page "Item Ledger Entries";
                    RunPageLink =
                        "Item No." = FIELD("No."),
                        "Variant Code" = FIELD("Variant Code"),
                        "Location Code" = FIELD("Location Code");
                }

                action("Availability by Location")
                {
                    ApplicationArea = All;
                    Image = ItemAvailability;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item availability by location.';

                    RunObject = Page "Item Availability by Location";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Availability by Variant")
                {
                    ApplicationArea = All;
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item availability by variant.';

                    RunObject = Page "Item Availability by Variant";
                    RunPageLink = "No." = FIELD("No.");
                }
            }
        }
    }
}