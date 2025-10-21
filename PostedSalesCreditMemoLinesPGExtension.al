pageextension 50182 "PstdSalesCrMemoLines Ext" extends "Posted Sales Credit Memo Lines" //182
{
    Caption = 'Posted Sales Credit Memo Lines (Ext)';

    actions
    {
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Posted Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Image = CreditMemo;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the posted sales credit memo for this line.';

                    RunObject = Page "Posted Sales Credit Memo";
                    RunPageLink = "No." = FIELD("Document No.");
                }

                action("Item Card")
                {
                    ApplicationArea = All;
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the item card for the selected line.';

                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item ledger entries for this item/variant.';

                    RunObject = Page "Item Ledger Entries";
                    RunPageLink =
                        "Item No." = FIELD("No."),
                        "Variant Code" = FIELD("Variant Code");
                }

                action("Availability by Location")
                {
                    ApplicationArea = All;
                    Image = ItemAvailability;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show availability by location for this item.';

                    RunObject = Page "Item Availability by Location";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Availability by Variant")
                {
                    ApplicationArea = All;
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show availability by variant for this item.';

                    RunObject = Page "Item Availability by Variant";
                    RunPageLink = "No." = FIELD("No.");
                }
            }
        }
    }
}