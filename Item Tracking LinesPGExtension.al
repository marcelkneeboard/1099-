pageextension 50253 "ItemTrackingLines Ext" extends "Item Tracking Lines" //6510
{
    Caption = 'Item Tracking Lines (Ext)';

    actions
    {
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Item Tracing")
                {
                    ApplicationArea = All;
                    Image = Navigate;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open Item Tracing filtered to the selected item.';
                    RunObject = Page "Item Tracing";
                    RunPageLink =
                        "Item No." = FIELD("Item No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show Item Ledger Entries for the selected item/lot.';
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
                    Promoted = false;
                    ToolTip = 'Open Item Tracking Entries filtered to this item/lot/serial.';
                    RunObject = Page "Item Tracking Entries";
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Lot No." = FIELD("Lot No."),
                        "Serial No." = FIELD("Serial No.");
                }

                action("Lot No. Information Card")
                {
                    ApplicationArea = All;
                    Image = LotInfo;
                    Promoted = false;
                    ToolTip = 'Open the Lot No. Information Card for the current lot.';
                    RunObject = Page "Lot No. Information Card";
                    RunPageMode = View;
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Variant Code" = FIELD("Variant Code"),
                        "Lot No." = FIELD("Lot No.");
                }
            }
        }
    }
}