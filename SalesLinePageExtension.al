pageextension 50171 "Sales Lines Ext" extends "Sales Lines" //516
{
    Caption = 'Sales Lines (Ext)';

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
            }
        }
    }
}