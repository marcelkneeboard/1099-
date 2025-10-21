pageextension 50117 "Item Registers Ext" extends "Item Registers" //117
{
    actions
    {
        // Add a new group at the end of the Navigation area
        addlast(Navigation)
        {
            group(RegisterExt)
            {
                Caption = '&Register';

                action(OpenItemLedger)
                {
                    ApplicationArea = All;
                    Caption = 'Item Ledger';
                    Image = ItemLedger;
                    trigger OnAction()
                    var
                        ItemLedgEntry: Record "Item Ledger Entry";
                    begin
                        // Filter entries belonging to this register
                        if (Rec."From Entry No." <> 0) or (Rec."To Entry No." <> 0) then
                            ItemLedgEntry.SetRange("Entry No.", Rec."From Entry No.", Rec."To Entry No.");
                        Page.Run(Page::"Item Ledger Entries", ItemLedgEntry);
                    end;
                }

                action(OpenPhysInventoryLedger)
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Invent&ory Ledger';
                    Image = PhysicalInventory;
                    trigger OnAction()
                    var
                        PhysInvLedgEntry: Record "Phys. Inventory Ledger Entry";
                    begin
                        if (Rec."From Phys. Inventory Entry No." <> 0) or (Rec."To Phys. Inventory Entry No." <> 0) then
                            PhysInvLedgEntry.SetRange("Entry No.", Rec."From Phys. Inventory Entry No.", Rec."To Phys. Inventory Entry No.");
                        Page.Run(Page::"Phys. Inventory Ledger Entries", PhysInvLedgEntry);
                    end;
                }

                action(OpenValueEntries)
                {
                    ApplicationArea = All;
                    Caption = 'Value Entries';
                    Image = ValueLedger;
                    trigger OnAction()
                    var
                        ValueEntry: Record "Value Entry";
                    begin
                        if (Rec."From Value Entry No." <> 0) or (Rec."To Value Entry No." <> 0) then
                            ValueEntry.SetRange("Entry No.", Rec."From Value Entry No.", Rec."To Value Entry No.");
                        Page.Run(Page::"Value Entries", ValueEntry);
                    end;
                }

                action(OpenCapacityLedger)
                {
                    ApplicationArea = All;
                    Caption = '&Capacity Ledger';
                    Image = CapacityLedger;
                    trigger OnAction()
                    var
                        CapLedgEntry: Record "Capacity Ledger Entry";
                    begin
                        if (Rec."From Capacity Entry No." <> 0) or (Rec."To Capacity Entry No." <> 0) then
                            CapLedgEntry.SetRange("Entry No.", Rec."From Capacity Entry No.", Rec."To Capacity Entry No.");
                        Page.Run(Page::"Capacity Ledger Entries", CapLedgEntry);
                    end;
                }

                action(OpenItemLedgerEntryAlias)
                {
                    // Mirrors your last line: <Item Ledger Entry>
                    // Opens the same Item Ledger Entries page, keeping your caption text.
                    ApplicationArea = All;
                    Caption = 'Item Ledger Entry';
                    Image = ItemLedger;
                    trigger OnAction()
                    var
                        ItemLedgEntry: Record "Item Ledger Entry";
                    begin
                        if (Rec."From Entry No." <> 0) or (Rec."To Entry No." <> 0) then
                            ItemLedgEntry.SetRange("Entry No.", Rec."From Entry No.", Rec."To Entry No.");
                        Page.Run(Page::"Item Ledger Entries", ItemLedgEntry);
                    end;
                }
            }
        }
    }
}