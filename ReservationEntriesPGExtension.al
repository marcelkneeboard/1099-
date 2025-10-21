pageextension 50170 "Reservation Entries Ext" extends "Reservation Entries" //497
{
    Caption = 'Reservation Entries (Ext)';

    layout
    {
        // Rename a few captions (all of these fields exist in base)
        modify("Quantity (Base)")
        {
            Caption = 'Qty. (Base)';
        }
        modify("Expected Receipt Date")
        {
            Caption = 'Exp. Receipt Date';
        }
        modify("Shipment Date")
        {
            Caption = 'Ship Date';
        }
    }

    actions
    {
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

                    RunObject = Page "Item Ledger Entries";
                    RunPageLink =
                        "Item No." = FIELD("Item No."),
                        "Variant Code" = FIELD("Variant Code"),
                        "Location Code" = FIELD("Location Code"),
                        "Lot No." = FIELD("Lot No."),
                        "Serial No." = FIELD("Serial No.");
                }

                action("Item Card")
                {
                    ApplicationArea = All;
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;

                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("Item No.");
                }
            }
        }
    }
}