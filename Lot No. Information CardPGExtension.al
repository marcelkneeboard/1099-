pageextension 50251 "LotNoInfoCard Ext" extends "Lot No. Information Card" //6505
{
    Caption = 'Lot No. Information Card (Ext)';

    actions
    {
        // Add a compact "Related" group at the end of the Processing area
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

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
                    Promoted = true;
                    PromotedCategory = Process;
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
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open item tracing for this item.';

                    RunObject = Page "Item Tracing";
                    RunPageLink =
                        "Item No." = FIELD("Item No.");
                }

                action("Lot No. Information List")
                {
                    ApplicationArea = All;
                    Image = List;
                    Promoted = false;
                    ToolTip = 'Open the list of lot information records for this item.';

                    RunObject = Page "Lot No. Information List";
                    RunPageLink =
                        "Item No." = FIELD("Item No.");
                }
            }
        }
    }
}