pageextension 50172 "Purchase Lines Ext" extends "Purchase Lines" //518
{
    Caption = 'Purchase Lines (Ext)';

    actions
    {
        addlast(processing)
        {
            group("Related")
            {
                Caption = 'Related';

                action("Item Card")
                {
                    ApplicationArea = All;
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;

                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;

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

                    RunObject = Page "Item Availability by Location";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Availability by Variant")
                {
                    ApplicationArea = All;
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;

                    RunObject = Page "Item Availability by Variant";
                    RunPageLink = "No." = FIELD("No.");
                }

                action("Vendor Card")
                {
                    ApplicationArea = All;
                    Image = Vendor;
                    Promoted = true;
                    PromotedCategory = Process;

                    RunObject = Page "Vendor Card";
                    RunPageLink = "No." = FIELD("Buy-from Vendor No.");
                }
            }
        }
    }
}