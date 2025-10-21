pageextension 50732 "Item List Custom Ext" extends "Item List" //31
{
    layout
    {
        // Safe caption tweaks that exist on the base page
        modify("Description 2")
        {
            Caption = 'Pack Size';
            ApplicationArea = All;
        }
        modify("VAT Prod. Posting Group")
        {
            Caption = 'Tax Prod. Posting Group';
            ApplicationArea = All;
        }

        // Add our own "Quantity on Hand" column right after Description
        addafter(Description)
        {
            field(QuantityOnHandExt; Rec.Inventory)
            {
                Caption = 'Quantity on Hand';
                ApplicationArea = All;
                ToolTip = 'Shows current inventory (quantity on hand) for the item.';
            }
        }
    }

    actions
    {
        // Add only new, non-conflicting actions
        addlast(processing)
        {
            group("Extensions")
            {
                Caption = 'Extensions';

                action(OpenItemCard)
                {
                    Caption = 'Open Item Card';
                    Image = Card;
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        ItemCard: Page "Item Card";
                    begin
                        ItemCard.SetRecord(Rec);
                        ItemCard.Run();
                    end;
                }

                action(ShowLedgerEntries)
                {
                    Caption = 'Item Ledger Entries';
                    Image = Ledger;
                    ApplicationArea = All;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = FIELD("No.");
                }

                action(RefreshListExt)
                {
                    Caption = 'Refresh List';
                    Image = Refresh;
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }
}