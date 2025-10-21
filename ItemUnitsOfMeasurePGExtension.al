pageextension 50240 "ItemUOM Ext" extends "Item Units of Measure" //5404
{
    Caption = 'Item Units of Measure (Ext)';

    actions
    {
        // Put our actions at the end of the Processing area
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
                    ToolTip = 'Open the Item Card for the selected unit of measure line.';

                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("Item No.");
                }

                action("Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Image = LedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show item ledger entries for this item.';

                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }

                action("Availability by Location")
                {
                    ApplicationArea = All;
                    Image = ItemAvailability;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show availability by location for this item.';

                    RunObject = Page "Item Availability by Location";
                    RunPageLink = "No." = FIELD("Item No.");
                }

                action("Availability by Variant")
                {
                    ApplicationArea = All;
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Show availability by variant for this item.';

                    RunObject = Page "Item Availability by Variant";
                    RunPageLink = "No." = FIELD("Item No.");
                }

                action("Units of Measure")
                {
                    ApplicationArea = All;
                    Image = UnitOfMeasure;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the Units of Measure list (global UOMs).';

                    RunObject = Page "Units of Measure";
                }
            }
        }
    }
}