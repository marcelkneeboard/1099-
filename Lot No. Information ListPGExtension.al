pageextension 50252 "LotNoInfoList Ext" extends "Lot No. Information List" //6508
{
    Caption = 'Lot No. Information List (Ext)';

    actions
    {
        // Add a compact "Related" group at the end of the Processing area
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Open Card")
                {
                    ApplicationArea = All;
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the lot information card for the selected record.';
                    RunObject = Page "Lot No. Information Card";
                    RunPageMode = View;
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Variant Code" = FIELD("Variant Code"),
                        "Lot No." = FIELD("Lot No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item ledger entries for this lot.';
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Variant Code" = FIELD("Variant Code"),
                        "Lot No." = FIELD("Lot No.");
                }

                action("Item Tracking Entries")
                {
                    ApplicationArea = All;
                    Image = ItemTrackingLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open item tracking entries filtered to this lot.';
                    RunObject = Page "Item Tracking Entries";
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Lot No." = FIELD("Lot No.");
                }

                action("Warehouse Entries")
                {
                    ApplicationArea = All;
                    Image = Warehouse;
                    Promoted = false;
                    ToolTip = 'View warehouse entries for this lot.';
                    RunObject = Page "Warehouse Entries";
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Lot No." = FIELD("Lot No.");
                }

                action("Item Tracing")
                {
                    ApplicationArea = All;
                    Image = Navigate;
                    Promoted = false;
                    ToolTip = 'Open item tracing for this item.';
                    RunObject = Page "Item Tracing";
                    RunPageLink =
                        "Item No." = FIELD("Item No.");
                }
            }
        }
    }
}