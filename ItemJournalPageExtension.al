pageextension 50740 "Item Journal Ext" extends "Item Journal" //40
{
    layout
    {
        // Rename the batch selector caption
        modify(CurrentJnlBatchName)
        {
            Caption = 'Batch Name';
        }

        // Add extra columns at the end of Content
        addlast(Content)
        {
            repeater(ExtraColumns)
            {
                Caption = 'Additional Fields';

                field("Posting Date_Ext"; Rec."Posting Date") { }
                field("Document Date_Ext"; Rec."Document Date") { }
                field("Entry Type_Ext"; Rec."Entry Type") { }
                field("Document No._Ext"; Rec."Document No.") { }
                field("External Document No._Ext"; Rec."External Document No.") { }
                field("Item No._Ext"; Rec."Item No.") { }
                field("Variant Code_Ext"; Rec."Variant Code") { }
                field(Description_Ext; Rec.Description) { }
                field("Shortcut Dimension 1 Code_Ext"; Rec."Shortcut Dimension 1 Code") { }
                field("Shortcut Dimension 2 Code_Ext"; Rec."Shortcut Dimension 2 Code") { }

                // The following ShortcutDimCode[x] are page variables in some versions.
                // If they error in your build, leave them commented.
                // field(ShortcutDimCode3; ShortcutDimCode[3]) { Caption = 'ShortcutDimCode[3]'; }
                // field(ShortcutDimCode4; ShortcutDimCode[4]) { Caption = 'ShortcutDimCode[4]'; }
                // field(ShortcutDimCode5; ShortcutDimCode[5]) { Caption = 'ShortcutDimCode[5]'; }
                // field(ShortcutDimCode6; ShortcutDimCode[6]) { Caption = 'ShortcutDimCode[6]'; }
                // field(ShortcutDimCode7; ShortcutDimCode[7]) { Caption = 'ShortcutDimCode[7]'; }
                // field(ShortcutDimCode8; ShortcutDimCode[8]) { Caption = 'ShortcutDimCode[8]'; }

                field("Location Code_Ext"; Rec."Location Code") { }
                field("Bin Code_Ext"; Rec."Bin Code") { }
                field("Container License Plate_Ext"; Rec."Container License Plate") { }
                field("Salespers./Purch. Code_Ext"; Rec."Salespers./Purch. Code") { }
                field("Gen. Bus. Posting Group_Ext"; Rec."Gen. Bus. Posting Group") { }
                field("Gen. Prod. Posting Group_Ext"; Rec."Gen. Prod. Posting Group") { }
                field("Lot No._Ext"; Rec."Lot No.") { }
                field("Expiration Date_Ext"; Rec."Expiration Date") { }
                field(Quantity_Ext; Rec.Quantity) { }
                field("Unit of Measure Code_Ext"; Rec."Unit of Measure Code") { }
                field("Creation Date_Ext"; Rec."Creation Date") { }
                field("Quantity (Alt.)_Ext"; Rec."Quantity (Alt.)") { }
                field("Unit Amount_Ext"; Rec."Unit Amount") { }
                field(Amount_Ext; Rec.Amount) { }
                field("Discount Amount_Ext"; Rec."Discount Amount") { }
                field("Indirect Cost %_Ext"; Rec."Indirect Cost %") { }
                field("Unit Cost_Ext"; Rec."Unit Cost") { }
                field("Applies-to Entry_Ext"; Rec."Applies-to Entry") { }
                field("Applies-from Entry_Ext"; Rec."Applies-from Entry") { }
                field("Transaction Type_Ext"; Rec."Transaction Type") { }
                field("Transport Method_Ext"; Rec."Transport Method") { }
                field("Country/Region Code_Ext"; Rec."Country/Region Code") { }
                field("Return Reason Code_Ext"; Rec."Return Reason Code") { }
                field("Reason Code_Ext"; Rec."Reason Code") { }
            }
        }

        // FactBoxes:
        // Removed "Item Alt. Quantity FactBox" (missing) and SubPageLink that caused errors.
        // If you DO have valid FactBoxes, add them back here without SubPageLink first,
        // then add a SubPageLink only when you know the target field names match.
        // addlast(FactBoxes)
        // {
        //     part(ItemReplenishmentFB; "Item Replenishment FactBox") { }
        // }
    }

    actions
    {
        addlast(Processing)
        {
            group(LineExt)
            {
                Caption = '&Line';

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    RunObject = Page "Dimension Set Entries";
                    RunPageLink = "Dimension Set ID" = FIELD("Dimension Set ID");
                }

                action(ItemTrackingLinesExt)
                {
                    Caption = 'Item &Tracking Lines';
                    RunObject = Page "Item Tracking Lines";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  "Location Code" = FIELD("Location Code"),
                                  "Lot No." = FIELD("Lot No.");
                }

                action(NewContainerExt)
                {
                    Caption = 'New Container';
                    trigger OnAction()
                    begin
                        Message('Implement your "New Container" action here.');
                    end;
                }

                action(BinContentsExt)
                {
                    Caption = 'Bin Contents';
                    RunObject = Page "Bin Contents";
                    RunPageLink = "Location Code" = FIELD("Location Code"),
                                  "Bin Code" = FIELD("Bin Code");
                }

                action(AltQtyLinesExt)
                {
                    Caption = 'Alternate Quantity Lines';
                    trigger OnAction()
                    begin
                        Message('Hook to your Alternate Quantity Lines page/report.');
                    end;
                }

                separator(SepLine1) { }

                action(RecalcUnitAmountExt)
                {
                    Caption = '&Recalculate Unit Amount';
                    trigger OnAction()
                    begin
                        Message('Add your recalculation routine here.');
                    end;
                }
            }

            group(ItemExt)
            {
                Caption = '&Item';

                action(ItemCardExt)
                {
                    Caption = 'Card';
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("Item No.");
                }

                action(ItemLedgerEntriesExt)
                {
                    Caption = 'Ledger E&ntries';
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }
            }

            group(ItemAvailabilityByExt)
            {
                Caption = 'Item Availability by';

                action(AvailEventExt)
                {
                    Caption = 'Event';
                    RunObject = Page "Item Availability by Event";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }
                action(AvailPeriodExt)
                {
                    Caption = 'Period';
                    RunObject = Page "Item Availability by Periods";
                    RunPageLink = "No." = FIELD("Item No.");
                }
                action(AvailVariantExt)
                {
                    Caption = 'Variant';
                    RunObject = Page "Item Availability by Variant";
                    RunPageLink = "No." = FIELD("Item No.");
                }
                action(AvailLocationExt)
                {
                    Caption = 'Location';
                    RunObject = Page "Item Availability by Location";
                    RunPageLink = "No." = FIELD("Item No.");
                }
                action(AvailBomLevelExt)
                {
                    Caption = 'BOM Level';
                    RunObject = Page "Item Availability by BOM Level";
                    RunPageLink = "No." = FIELD("Item No.");
                }
            }
            group(FunctionsExt)
            {
                Caption = 'F&unctions';

                action(ExplodeBOMExt)
                {
                    Caption = 'E&xplode BOM';
                    trigger OnAction()
                    begin
                        Message('Call Explode BOM (e.g., report or codeunit) here.');
                    end;
                }

                action(CalcWhseAdjustmentExt)
                {
                    Caption = '&Calculate Whse. Adjustment';
                    trigger OnAction()
                    begin
                        Message('Implement Calculate Whse. Adjustment here.');
                    end;
                }

                separator(SepFunc1) { }

                action(GetStdJrnlExt)
                {
                    Caption = '&Get Standard Journals';
                    trigger OnAction()
                    begin
                        Message('Open your "Get Standard Journals" routine.');
                    end;
                }

                action(SaveAsStdJrnlExt)
                {
                    Caption = '&Save as Standard Journal';
                    trigger OnAction()
                    begin
                        Message('Open your "Save as Standard Journal" routine.');
                    end;
                }
            }

            group(PostingExt)
            {
                Caption = 'P&osting';

                action(TestReportExt)
                {
                    Caption = 'Test Report';
                    trigger OnAction()
                    begin
                        Message('Run your test report here.');
                    end;
                }

                action(PostExt)
                {
                    Caption = 'P&ost';
                    trigger OnAction()
                    begin
                        Message('Invoke your posting routine here.');
                    end;
                }

                action(PostAndPrintExt)
                {
                    Caption = 'Post and &Print';
                    trigger OnAction()
                    begin
                        Message('Invoke your post-and-print routine here.');
                    end;
                }

                action(PrintExt)
                {
                    Caption = '&Print';
                    trigger OnAction()
                    begin
                        Message('Run your print routine here.');
                    end;
                }
            }
        }
    }
}