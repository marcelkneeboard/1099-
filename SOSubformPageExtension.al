pageextension 50122 "SalesOrderSubformExt" extends "Sales Order Subform" //46
{
    layout
    {
        // Add columns at the end of the main repeater you provided as <Control1>
        addlast(Control1)
        {
            // === Standard / broadly available fields (safe to add) ===
            field(Ext_Type; Rec.Type) { ApplicationArea = All; Caption = 'Type'; }
            field(Ext_No; Rec."No.") { ApplicationArea = All; Caption = 'No.'; }
            field(Ext_ShortcutDim2; Rec."Shortcut Dimension 2 Code")
            { ApplicationArea = All; Caption = 'Shortcut Dimension 2 Code'; }
            field(Ext_ItemReferenceNo; Rec."Item Reference No.")
            {
                ApplicationArea = All;
                Caption = 'Item Reference No.';
            }
            field(Ext_ICPartnerCode; Rec."IC Partner Code") { ApplicationArea = All; Caption = 'IC Partner Code'; }
            field(Ext_ICPartnerRefType; Rec."IC Partner Ref. Type")
            { ApplicationArea = All; Caption = 'IC Partner Ref. Type'; }
            field(Ext_ICPartnerReference; Rec."IC Partner Reference")
            { ApplicationArea = All; Caption = 'IC Partner Reference'; }
            field(Ext_OriginalQty; Rec."Original Quantity") { ApplicationArea = All; Caption = 'Original Quantity'; }
            field(Ext_VariantCode; Rec."Variant Code") { ApplicationArea = All; Caption = 'Variant Code'; }
            field(Ext_SubstitutionAvail; Rec."Substitution Available")
            { ApplicationArea = All; Caption = 'Substitution Available'; }
            field(Ext_PurchasingCode; Rec."Purchasing Code") { ApplicationArea = All; Caption = 'Purchasing Code'; }
            field(Ext_Nonstock; Rec.Nonstock) { ApplicationArea = All; Caption = 'Nonstock'; }

            field(Ext_VATProdPostingGroup; Rec."VAT Prod. Posting Group")
            { ApplicationArea = All; Caption = 'Tax Prod. Posting Group'; }
            field(Ext_Description; Rec.Description) { ApplicationArea = All; Caption = 'Description'; }
            field(Ext_Description2; Rec."Description 2") { ApplicationArea = All; Caption = 'Pack Size'; }
            // field(Ext_DescriptionUS; Rec."Description US") { ApplicationArea = All; Caption = 'Description US'; } // <- custom?

            field(Ext_DropShipment; Rec."Drop Shipment") { ApplicationArea = All; Caption = 'Drop Shipment'; }
            field(Ext_SpecialOrder; Rec."Special Order") { ApplicationArea = All; Caption = 'Special Order'; }
            field(Ext_SpecialOrderPurchNo; Rec."Special Order Purchase No.")
            { ApplicationArea = All; Caption = 'Special Order Purchase No.'; }
            field(Ext_SpecialOrderPurchLineNo; Rec."Special Order Purch. Line No.")
            { ApplicationArea = All; Caption = 'Special Order Purch. Line No.'; }

            field(Ext_ReturnReasonCode; Rec."Return Reason Code")
            { ApplicationArea = All; Caption = 'Return Reason Code'; }
            field(Ext_PackageTrackingNo; Rec."Package Tracking No.")
            { ApplicationArea = All; Caption = 'Package Tracking No.'; }
            field(Ext_LocationCode; Rec."Location Code") { ApplicationArea = All; Caption = 'Location Code'; }
            field(Ext_BinCode; Rec."Bin Code") { ApplicationArea = All; Caption = 'Bin Code'; }

            // field(Ext_SalesSample; Rec."Sales Sample")     { ApplicationArea = All; Caption = 'Sales Sample'; } // <- custom?
            field(Ext_Reserve; Rec.Reserve) { ApplicationArea = All; Caption = 'Reserve'; }
            // field(Ext_QtyChangeReason; Rec."Qty Change Reason Code") { ApplicationArea = All; Caption = 'Qty Change Reason Code'; } // <- custom?

            field(Ext_Quantity; Rec.Quantity) { ApplicationArea = All; Caption = 'Quantity'; }
            // field(Ext_CaseQtyRW; Rec."Case Qty Random Weight") { ApplicationArea = All; Caption = 'Case Qty - RW'; } // <- custom?

            // field(Ext_Settlement; Rec.Settlement)          { ApplicationArea = All; Caption = 'Settlement'; } // <- custom?

            field(Ext_QtyToAssemble; Rec."Qty. to Assemble to Order")
            { ApplicationArea = All; Caption = 'Qty. to Assemble to Order'; }
            field(Ext_ReservedQty; Rec."Reserved Quantity") { ApplicationArea = All; Caption = 'Reserved Quantity'; }

            field(Ext_UnitOfMeasureCode; Rec."Unit of Measure Code")
            { ApplicationArea = All; Caption = 'Unit of Measure Code'; }
            field(Ext_UnitOfMeasure; Rec."Unit of Measure") { ApplicationArea = All; Caption = 'Unit of Measure'; }

            field(Ext_QuantityAlt; Rec."Quantity (Base)") { ApplicationArea = All; Caption = 'Quantity (Alt.)'; } // maps to base qty
            field(Ext_UnitCostLCY; Rec."Unit Cost (LCY)") { ApplicationArea = All; Caption = 'Unit Cost ($)'; }

            field(Ext_UnitPrice; Rec."Unit Price") { ApplicationArea = All; Caption = 'Unit Price'; }
            // field(Ext_UnitPriceFOB; Rec."Unit Price (FOB)")        { ApplicationArea = All; Caption = 'Unit Price (FOB)'; } // <- custom?
            // field(Ext_UnitPriceFreight; Rec."Unit Price (Freight)") { ApplicationArea = All; Caption = 'Unit Price (Freight)'; } // <- custom?
            // field(Ext_EDIUnitPrice; Rec."EDI Unit Price")           { ApplicationArea = All; Caption = 'EDI Unit Price'; } // <- custom?
            // field(Ext_UnitPriceNet; Rec."Unit Price Net")           { ApplicationArea = All; Caption = 'Unit Price Net'; } // <- custom?

            field(Ext_TaxLiable; Rec."Tax Liable") { ApplicationArea = All; Caption = 'Tax Liable'; }
            field(Ext_TaxAreaCode; Rec."Tax Area Code") { ApplicationArea = All; Caption = 'Tax Area Code'; }
            field(Ext_TaxGroupCode; Rec."Tax Group Code") { ApplicationArea = All; Caption = 'Tax Group Code'; }

            field(Ext_LineAmount; Rec."Line Amount") { ApplicationArea = All; Caption = 'Line Amount'; }
            field(Ext_AmtInclVAT; Rec."Amount Including VAT") { ApplicationArea = All; Caption = 'Amount Including Tax'; }
            // field(Ext_LineAmtFreight; Rec."Line Amount (Freight)")  { ApplicationArea = All; Caption = 'Line Amount (Freight)'; } // <- custom?

            field(Ext_LineDiscType; Rec."Line Discount Type") { ApplicationArea = All; Caption = 'Line Discount Type'; }
            field(Ext_LineDiscPct; Rec."Line Discount %") { ApplicationArea = All; Caption = 'Line Discount %'; }
            field(Ext_LineDiscAmt; Rec."Line Discount Amount")
            { ApplicationArea = All; Caption = 'Line Discount Amount'; }
            // field(Ext_LineDiscUnitAmt; Rec."Line Discount Unit Amount") { ApplicationArea = All; Caption = 'Line Discount Unit Amount'; } // <- custom?

            field(Ext_PrepaymentPct; Rec."Prepayment %") { ApplicationArea = All; Caption = 'Prepayment %'; }
            field(Ext_PrepmtLineAmount; Rec."Prepmt. Line Amount")
            { ApplicationArea = All; Caption = 'Prepmt. Line Amount'; }
            field(Ext_PrepmtAmtInv; Rec."Prepmt. Amt. Inv.") { ApplicationArea = All; Caption = 'Prepmt. Amt. Inv.'; }

            field(Ext_AllowInvoiceDisc; Rec."Allow Invoice Disc.")
            { ApplicationArea = All; Caption = 'Allow Invoice Disc.'; }
            field(Ext_InvDiscountAmount; Rec."Inv. Discount Amount")
            { ApplicationArea = All; Caption = 'Inv. Discount Amount'; }

            field(Ext_LotNo; Rec."Lot No.") { ApplicationArea = All; Caption = 'Lot No.'; }
            field(Ext_ExpirationDate; Rec."Expiration Date") { ApplicationArea = All; Caption = 'Expiration Date'; }

            // === Shipping / dates ===
            field(Ext_RequestedDeliveryDate; Rec."Requested Delivery Date")
            { ApplicationArea = All; Caption = 'Requested Delivery Date'; }
            field(Ext_PromisedDeliveryDate; Rec."Promised Delivery Date")
            { ApplicationArea = All; Caption = 'Promised Delivery Date'; }
            field(Ext_PlannedDeliveryDate; Rec."Planned Delivery Date")
            { ApplicationArea = All; Caption = 'Planned Delivery Date'; }
            field(Ext_PlannedShipmentDate; Rec."Planned Shipment Date")
            { ApplicationArea = All; Caption = 'Planned Shipment Date'; }
            field(Ext_ShipmentDate; Rec."Shipment Date") { ApplicationArea = All; Caption = 'Shipment Date'; }

            field(Ext_ShipmentMethodCode; Rec."Shipment Method Code")
            { ApplicationArea = All; Caption = 'Shipment Method Code'; }
            field(Ext_ShippingAgentCode; Rec."Shipping Agent Code")
            { ApplicationArea = All; Caption = 'Shipping Agent Code'; }
            field(Ext_ShippingAgentServiceCode; Rec."Shipping Agent Service Code")
            { ApplicationArea = All; Caption = 'Shipping Agent Service Code'; }
            field(Ext_ShippingTime; Rec."Shipping Time") { ApplicationArea = All; Caption = 'Shipping Time'; }

            // === Warehouse stats (base) ===
            field(Ext_WhseOutstandingQty; Rec."Whse. Outstanding Qty.")
            { ApplicationArea = All; Caption = 'Whse. Outstanding Qty.'; }
            field(Ext_WhseOutstandingQtyBase; Rec."Whse. Outstanding Qty. (Base)")
            { ApplicationArea = All; Caption = 'Whse. Outstanding Qty. (Base)'; }

            // === Keys / IDs ===
            field(Ext_DocumentNo; Rec."Document No.") { ApplicationArea = All; Caption = 'Document No.'; }
            field(Ext_LineNo; Rec."Line No.") { ApplicationArea = All; Caption = 'Line No.'; }

            // === Common customs (leave commented until fields exist on your DB) ===
            // field(Ext_RemainingVendorShelfLife; Rec."Remaining Shelf Life") { ApplicationArea = All; Caption = 'Remaining Shelf Life'; }
            // field(Ext_FreshnessDateText; Rec.FreshnessDateText) { ApplicationArea = All; Caption = 'Freshness Date'; }
            // field(Ext_OldestAcceptFreshDate; Rec."Oldest Accept. Freshness Date") { ApplicationArea = All; Caption = 'Oldest Acceptable Freshness Date'; }
            // field(Ext_StagedQty; Rec."Staged Quantity") { ApplicationArea = All; Caption = 'Staged Quantity'; }
            // field(Ext_QtyToShip; Rec."Qty. to Ship") { ApplicationArea = All; Caption = 'Qty. to Ship'; }
            // field(Ext_QtyToShipAlt; Rec."Qty. to Ship (Alt.)") { ApplicationArea = All; Caption = 'Qty. to Ship (Alt.)'; }
            // field(Ext_QtyShipped; Rec."Quantity Shipped") { ApplicationArea = All; Caption = 'Quantity Shipped'; }
            // field(Ext_QtyShippedAlt; Rec."Qty. Shipped (Alt.)") { ApplicationArea = All; Caption = 'Qty. Shipped (Alt.)'; }
            // field(Ext_QtyToInvoice; Rec."Qty. to Invoice") { ApplicationArea = All; Caption = 'Qty. to Invoice'; }
            // field(Ext_QtyToInvoiceAlt; Rec."Qty. to Invoice (Alt.)") { ApplicationArea = All; Caption = 'Qty. to Invoice (Alt.)'; }
            // field(Ext_QtyInvoiced; Rec."Quantity Invoiced") { ApplicationArea = All; Caption = 'Quantity Invoiced'; }
            // field(Ext_QtyInvoicedAlt; Rec."Qty. Invoiced (Alt.)") { ApplicationArea = All; Caption = 'Qty. Invoiced (Alt.)'; }

            // …(add more of your custom fields here as you enable them in table 37 "Sales Line")
        }
    }

    actions
    {
        // Put these in the same place users expect: Processing group on the subform
        addlast(Processing)
        {
            group(LineGrpExt)
            {
                Caption = '&Line';

                // Item Availability by …
                group(ItemAvailabilityByGrpExt)
                {
                    Caption = 'Item Availability by';

                    action(AvailEventExt)
                    {
                        Caption = 'Event';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Event');
                        end;
                    }
                    action(AvailPeriodExt)
                    {
                        Caption = 'Period';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Period');
                        end;
                    }
                    action(AvailVariantExt)
                    {
                        Caption = 'Variant';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Variant');
                        end;
                    }
                    action(AvailLocationExt)
                    {
                        Caption = 'Location';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by Location');
                        end;
                    }
                    action(AvailBOMLevelExt)
                    {
                        Caption = 'BOM Level';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Item Availability by BOM Level');
                        end;
                    }
                }

                // Other line actions you listed
                action(ReservationEntriesExt)
                {
                    Caption = 'Reservation Entries';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Reservation Entries');
                    end;
                }
                action(ItemTrackingLinesExt)
                {
                    Caption = 'Item &Tracking Lines';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Item Tracking Lines');
                    end;
                }
                action(ContainersExt)
                {
                    Caption = 'Con&tainers';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Containers');
                    end;
                }
                action(SelectItemSubstitutionExt)
                {
                    Caption = 'Select Item Substitution';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Select Item Substitution');
                    end;
                }
                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Dimensions');
                    end;
                }
                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Comments');
                    end;
                }
                action(ItemChargeAssignmentExt)
                {
                    Caption = 'Item Charge &Assignment';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Item Charge Assignment');
                    end;
                }
                action(LotPreferencesExt)
                {
                    Caption = 'Lot Preferences';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Lot Preferences');
                    end;
                }
                action(OrderPromisingExt)
                {
                    Caption = 'Order &Promising';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Order Promising');
                    end;
                }
                action(SalesHistoryExt)
                {
                    Caption = 'Sales &History';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Sales History');
                    end;
                }
                action(VerifyCountryRegistrationsExt)
                {
                    Caption = 'Verify Country Registrations';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Verify Country Registrations');
                    end;
                }

                // Assemble to Order group
                group(AssembleToOrderGrpExt)
                {
                    Caption = 'Assemble to Order';

                    action(AssembleToOrderLinesExt)
                    {
                        Caption = 'Assemble-to-Order Lines';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Assemble-to-Order Lines');
                        end;
                    }
                    action(RollUpPriceExt)
                    {
                        Caption = 'Roll Up &Price';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Roll Up Price');
                        end;
                    }
                    action(RollUpCostExt)
                    {
                        Caption = 'Roll Up &Cost';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Roll Up Cost');
                        end;
                    }
                    action(DeferralScheduleExt)
                    {
                        Caption = 'Deferral Schedule';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Deferral Schedule');
                        end;
                    }
                }

                // Functions group
                group(FunctionsGrpExt)
                {
                    Caption = 'F&unctions';

                    action(GetPriceExt) { Caption = 'Get Price'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Price'); end; }
                    action(GetLineDiscountExt) { Caption = 'Get Li&ne Discount'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Line Discount'); end; }
                    action(ResetSalesContractExt) { Caption = 'Reset Sales &Contract'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reset Sales Contract'); end; }
                    action(ExplodeBOMExt) { Caption = 'E&xplode BOM'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Explode BOM'); end; }
                    action(InsertExtTextExt) { Caption = 'Insert &Ext. Text'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Insert Ext. Text'); end; }
                    action(ReserveExt) { Caption = '&Reserve'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reserve'); end; }
                    action(OrderTrackingExt) { Caption = 'Order &Tracking'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Order Tracking'); end; }
                    action(NonstockItemsExt) { Caption = 'Nonstoc&k Items'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Nonstock Items'); end; }
                    action(ChangeSalesOrderLineExt) { Caption = 'Change Sales Order Line'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Change Sales Order Line'); end; }
                    action(PostSettlementExt) { Caption = 'Post Settlement'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Settlement'); end; }
                    action(DeleteSpecialOrderLinkExt) { Caption = '<Delete Special Order Link>'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Delete Special Order Link'); end; }
                    action(ShortShelfLifeItemsExt) { Caption = '<Short Shelf Life Items>'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Short Shelf Life Items'); end; }
                }

                // Order / Drop Shipment / Special Order groups (as menus with stubs)
                group(OrderGrpExt) { Caption = 'O&rder'; }
                group(DropShipmentGrpExt)
                {
                    Caption = 'Dr&op Shipment';
                    action(CreatePurchaseOrderExt)
                    {
                        Caption = 'Purchase &Order';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Create Purchase Order (Drop Shipment)');
                        end;
                    }
                }
                group(SpecialOrderGrpExt)
                {
                    Caption = 'Speci&al Order';
                    action(CreateSpecialPOExt)
                    {
                        Caption = 'Purchase &Order';
                        ApplicationArea = All;
                        trigger OnAction()
                        begin
                            Message('TODO: Create Purchase Order (Special Order)');
                        end;
                    }
                }
            }
        }
    }
}