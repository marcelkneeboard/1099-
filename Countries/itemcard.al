pageextension 50820 "Item Card Ext (NAV Layout)" extends "Item Card" //30
{
    layout
    {
        // Keep the big custom block but HIDE it
        addfirst(Content)
        {
            group(Ext_NAVLayout)
            {
                Caption = 'NAV Layout (Custom)';
                Visible = false;   // << hides this whole fast tab

                // ===== General =====
                group(Ext_General)
                {
                    Caption = 'General';

                    field(Ext_No; Rec."No.") { ApplicationArea = All; Caption = 'No.'; }
                    field(Ext_GlobalDim2; Rec."Global Dimension 2 Code") { ApplicationArea = All; }
                    field(Ext_Description; Rec.Description) { ApplicationArea = All; Caption = 'Description'; }
                    field(Ext_Description2; Rec."Description 2") { ApplicationArea = All; Caption = 'Pack Size'; }
                    field(Ext_BaseUOM; Rec."Base Unit of Measure") { ApplicationArea = All; }
                    field(Ext_AssemblyBOM; Rec."Assembly BOM") { ApplicationArea = All; }
                    field(Ext_ShelfNo; Rec."Shelf No.") { ApplicationArea = All; }
                    field(Ext_AutoExtTexts; Rec."Automatic Ext. Texts") { ApplicationArea = All; Caption = 'Automatic Ext. Text'; }
                    field(Ext_CreatedFromNonstock; Rec."Created From Nonstock Item") { ApplicationArea = All; }
                    field(Ext_ItemCategory; Rec."Item Category Code") { ApplicationArea = All; }
                    field(Ext_ServiceItemGroup; Rec."Service Item Group") { ApplicationArea = All; }
                    field(Ext_ItemType; Rec."Item Type") { ApplicationArea = All; }
                    field(Ext_SearchDescription; Rec."Search Description") { ApplicationArea = All; }
                    field(Ext_Inventory; Rec.Inventory) { ApplicationArea = All; Caption = 'Quantity on Hand'; }
                    field(Ext_QtyOnPurchOrder; Rec."Qty. on Purch. Order") { ApplicationArea = All; }
                    field(Ext_QtyOnProdOrder; Rec."Qty. on Prod. Order") { ApplicationArea = All; }
                    field(Ext_QtyOnCompLines; Rec."Qty. on Component Lines") { ApplicationArea = All; }
                    field(Ext_QtyOnSalesOrder; Rec."Qty. on Sales Order") { ApplicationArea = All; }
                    field(Ext_QtyOnServiceOrder; Rec."Qty. on Service Order") { ApplicationArea = All; }
                    field(Ext_QtyOnJobOrder; Rec."Qty. on Job Order") { ApplicationArea = All; }
                    field(Ext_QtyOnAsmOrder; Rec."Qty. on Assembly Order") { ApplicationArea = All; }
                    field(Ext_QtyOnAsmComponent; Rec."Qty. on Asm. Component") { ApplicationArea = All; }
                    field(Ext_BlockedReasonCode; Rec."Blocked Reason Code") { ApplicationArea = All; Caption = 'Reason Code'; }
                    field(Ext_Blocked; Rec.Blocked) { ApplicationArea = All; }
                    field(Ext_LastDateModified; Rec."Last Date Modified") { ApplicationArea = All; }
                    field(Ext_StockoutWarning; Rec."Stockout Warning") { ApplicationArea = All; }
                    field(Ext_PreventNegativeInventory; Rec."Prevent Negative Inventory") { ApplicationArea = All; }
                }

                // ===== Invoicing =====
                group(Ext_Invoicing)
                {
                    Caption = 'Invoicing';

                    field(Ext_CostingMethod; Rec."Costing Method") { ApplicationArea = All; }
                    field(Ext_CostIsAdjusted; Rec."Cost is Adjusted") { ApplicationArea = All; }
                    field(Ext_CostPostedToGL; Rec."Cost is Posted to G/L") { ApplicationArea = All; }
                    field(Ext_StandardCost; Rec."Standard Cost") { ApplicationArea = All; }
                    field(Ext_UnitCost; Rec."Unit Cost") { ApplicationArea = All; }
                    field(Ext_OverheadRate; Rec."Overhead Rate") { ApplicationArea = All; }
                    field(Ext_IndirectCostPct; Rec."Indirect Cost %") { ApplicationArea = All; }
                    field(Ext_LastDirectCost; Rec."Last Direct Cost") { ApplicationArea = All; }
                    field(Ext_PriceProfitCalc; Rec."Price/Profit Calculation") { ApplicationArea = All; }
                    field(Ext_ProfitPct; Rec."Profit %") { ApplicationArea = All; }
                    field(Ext_UnitPrice; Rec."Unit Price") { ApplicationArea = All; }
                    field(Ext_UnitPriceAllCust; Rec."Unit Price - All Customers") { ApplicationArea = All; }
                    field(Ext_AllowSOPriceChange; Rec."Allow Sales Order Price Change") { ApplicationArea = All; }
                    field(Ext_GenProdPostingGrp; Rec."Gen. Prod. Posting Group") { ApplicationArea = All; }
                    field(Ext_VATProdPostingGrp; Rec."VAT Prod. Posting Group") { ApplicationArea = All; Caption = 'Tax Prod. Posting Group'; }
                    field(Ext_InventoryPostingGroup; Rec."Inventory Posting Group") { ApplicationArea = All; }
                    field(Ext_DefaultDeferralTemplateCode; Rec."Default Deferral Template Code") { ApplicationArea = All; Caption = 'Default Deferral Template'; }
                    field(Ext_NetInvoicedQty; Rec."Net Invoiced Qty.") { ApplicationArea = All; }
                    field(Ext_AllowInvoiceDisc; Rec."Allow Invoice Disc.") { ApplicationArea = All; }
                    field(Ext_ItemDiscGroup; Rec."Item Disc. Group") { ApplicationArea = All; }
                    field(Ext_SalesUOM; Rec."Sales Unit of Measure") { ApplicationArea = All; }
                    field(Ext_AppWkshUserId; Rec."Application Wksh. User ID") { ApplicationArea = All; }
                    field(Ext_TaxGroupCode; Rec."Tax Group Code") { ApplicationArea = All; }
                }

                // ===== Replenishment =====
                group(Ext_Replenishment)
                {
                    Caption = 'Replenishment';

                    field(Ext_ReplenishmentSystem; Rec."Replenishment System") { ApplicationArea = All; }
                    field(Ext_LeadTimeCalculation; Rec."Lead Time Calculation") { ApplicationArea = All; }
                    field(Ext_SupplyChainGroupCode; Rec."Supply Chain Group Code") { ApplicationArea = All; }
                    field(Ext_LabelUOM; Rec."Label Unit of Measure") { ApplicationArea = All; }
                }

                // ===== Purchase =====
                group(Ext_Purchase)
                {
                    Caption = 'Purchase';

                    group(Ext_VendorApprovalRequired)
                    {
                        Caption = 'Vendor Approval Required';

                        field(Ext_VendorApprovalRequired1; Rec."Vendor Approval Required") { ApplicationArea = All; }
                        field(Ext_VendorNo; Rec."Vendor No.") { ApplicationArea = All; }
                        field(Ext_VendorName; Rec."Vendor Name") { ApplicationArea = All; }
                        field(Ext_VendorItemNo; Rec."Vendor Item No.") { ApplicationArea = All; }
                        field(Ext_UseVendorNumberOnDocs; Rec."Use Vendor Number on Docs") { ApplicationArea = All; }
                        field(Ext_PurchUOM; Rec."Purch. Unit of Measure") { ApplicationArea = All; }
                        field(Ext_PurchasingGroupCode; Rec."Purchasing Group Code") { ApplicationArea = All; }
                        field(Ext_PurchasingCode; Rec."Purchasing Code") { ApplicationArea = All; }
                        field(Ext_UsageFormula; Rec."Usage Formula") { ApplicationArea = All; }
                    }
                }

                // ===== Production =====
                group(Ext_Production)
                {
                    Caption = 'Production';

                    field(Ext_ManufacturingPolicy; Rec."Manufacturing Policy") { ApplicationArea = All; }
                    field(Ext_RoutingNo; Rec."Routing No.") { ApplicationArea = All; }
                    field(Ext_ProductionBOMNo; Rec."Production BOM No.") { ApplicationArea = All; }
                    field(Ext_BOMType; Rec."BOM Type") { ApplicationArea = All; }
                    field(Ext_AutoPlanIfComponent; Rec."Auto Plan if Component") { ApplicationArea = All; }
                    field(Ext_ProductionGroupingItem; Rec."Production Grouping Item") { ApplicationArea = All; }
                    field(Ext_RoundingPrecision; Rec."Rounding Precision") { ApplicationArea = All; }
                    field(Ext_FlushingMethod; Rec."Flushing Method") { ApplicationArea = All; }
                    field(Ext_ScrapPct; Rec."Scrap %") { ApplicationArea = All; }
                    field(Ext_LotSize; Rec."Lot Size") { ApplicationArea = All; }
                }

                // ===== Assembly =====
                group(Ext_Assembly)
                {
                    Caption = 'Assembly';
                    field(Ext_AssemblyPolicy; Rec."Assembly Policy") { ApplicationArea = All; }
                }

                // ===== Planning =====
                group(Ext_Planning)
                {
                    Caption = 'Planning';

                    field(Ext_ReorderingPolicy; Rec."Reordering Policy") { ApplicationArea = All; }
                    field(Ext_Reserve; Rec.Reserve) { ApplicationArea = All; }
                    field(Ext_OrderTrackingPolicy; Rec."Order Tracking Policy") { ApplicationArea = All; }
                    field(Ext_SKUExists; Rec."Stockkeeping Unit Exists") { ApplicationArea = All; }
                    field(Ext_DampenerPeriod; Rec."Dampener Period") { ApplicationArea = All; }
                    field(Ext_DampenerQuantity; Rec."Dampener Quantity") { ApplicationArea = All; }
                    field(Ext_Critical; Rec.Critical) { ApplicationArea = All; }
                    field(Ext_SafetyLeadTime; Rec."Safety Lead Time") { ApplicationArea = All; }
                    field(Ext_SafetyStockQty; Rec."Safety Stock Quantity") { ApplicationArea = All; }
                }

                // ===== Lot-for-Lot Parameters =====
                group(Ext_LotForLotParams)
                {
                    Caption = 'Lot-for-Lot Parameters';

                    field(Ext_IncludeInventory; Rec."Include Inventory") { ApplicationArea = All; }
                    field(Ext_LotAccumulationPeriod; Rec."Lot Accumulation Period") { ApplicationArea = All; }
                    field(Ext_ReschedulingPeriod; Rec."Rescheduling Period") { ApplicationArea = All; }
                }

                // ===== Reorder-Point Parameters =====
                group(Ext_ReorderPoint)
                {
                    Caption = 'Reorder-Point Parameters';

                    group(Ext_ReorderPointInner)
                    {
                        Caption = '';
                        field(Ext_ReorderPointField; Rec."Reorder Point") { ApplicationArea = All; }
                        field(Ext_ReorderQty; Rec."Reorder Quantity") { ApplicationArea = All; }
                        field(Ext_MaxInventory; Rec."Maximum Inventory") { ApplicationArea = All; }
                        field(Ext_OverflowLevel; Rec."Overflow Level") { ApplicationArea = All; }
                        field(Ext_TimeBucket; Rec."Time Bucket") { ApplicationArea = All; }
                    }
                }

                // ===== Order Modifiers =====
                group(Ext_OrderModifiers)
                {
                    Caption = 'Order Modifiers';

                    group(Ext_OrderModifiersInner)
                    {
                        Caption = '';
                        field(Ext_MinOrderQty; Rec."Minimum Order Quantity") { ApplicationArea = All; }
                        field(Ext_MaxOrderQty; Rec."Maximum Order Quantity") { ApplicationArea = All; }
                        field(Ext_OrderMultiple; Rec."Order Multiple") { ApplicationArea = All; }
                        field(Ext_SO_MinQty; Rec."Sales Order Min. Qty") { ApplicationArea = All; }
                        field(Ext_SO_MinAmt; Rec."Sales Order Min. Amount") { ApplicationArea = All; }
                        field(Ext_SO_QtyMultiplier; Rec."SO Qty Multiplier") { ApplicationArea = All; }
                    }
                }

                // ===== Foreign Trade =====
                group(Ext_ForeignTrade)
                {
                    Caption = 'Foreign Trade';

                    field(Ext_GTIN; Rec.GTIN) { ApplicationArea = All; }
                    field(Ext_TariffNo; Rec."Tariff No.") { ApplicationArea = All; }
                    field(Ext_CountryOfOrigin; Rec."Country/Region of Origin Code") { ApplicationArea = All; }
                    field(Ext_NetWeight; Rec."Net Weight") { ApplicationArea = All; }
                    field(Ext_GrossWeight; Rec."Gross Weight") { ApplicationArea = All; }
                }

                // ===== Item Tracking =====
                group(Ext_ItemTracking)
                {
                    Caption = 'Item Tracking';

                    field(Ext_ItemTrackingCode; Rec."Item Tracking Code") { ApplicationArea = All; }
                    field(Ext_SerialNos; Rec."Serial Nos.") { ApplicationArea = All; }
                    field(Ext_LotNoAssignmentMethod; Rec."Lot No. Assignment Method") { ApplicationArea = All; }
                    field(Ext_LotNos; Rec."Lot Nos.") { ApplicationArea = All; }
                    field(Ext_ExpirationCalculation; Rec."Expiration Calculation") { ApplicationArea = All; }
                    field(Ext_QuarantineCalculation; Rec."Quarantine Calculation") { ApplicationArea = All; }
                    field(Ext_FreshnessCalcMethod; Rec."Freshness Calc. Method") { ApplicationArea = All; }
                    field(Ext_ShelfLife; Rec."Shelf Life") { ApplicationArea = All; }
                    field(Ext_LotStrength; Rec."Lot Strength") { ApplicationArea = All; }
                    field(Ext_CtryOfOriginReqd; Rec."Country/Region of Origin Reqd.") { ApplicationArea = All; }
                    field(Ext_CommManifestLotNos; Rec."Comm. Manifest Lot Nos.") { ApplicationArea = All; }
                    field(Ext_CommManifestUOM; Rec."Comm. Manifest UOM Code") { ApplicationArea = All; }
                }

                // ===== Specifications (old location) — still hidden (redundant because parent is hidden)
                group(Ext_Specifications)
                {
                    Caption = 'Specifications';
                    Visible = false;

                    field(Ext_WeightUOM; Rec."Weight UOM") { ApplicationArea = All; }
                    field(Ext_VolumeUOM; Rec."Volume UOM") { ApplicationArea = All; }
                    field(Ext_Density; Rec.Density) { ApplicationArea = All; Caption = 'Density'; }
                    field(Ext_SpecificGravity; Rec."Specific Gravity") { ApplicationArea = All; }
                    field(Ext_ChemCompApproved; Rec."Chemical Composition Approved") { ApplicationArea = All; }
                    field(Ext_MSDSNo; Rec."MSDS No.") { ApplicationArea = All; }
                    field(Ext_AltUOM; Rec."Alternate Unit of Measure") { ApplicationArea = All; }
                    field(Ext_CostingUnit; Rec."Costing Unit") { ApplicationArea = All; }
                    field(Ext_PricingUnit; Rec."Pricing Unit") { ApplicationArea = All; }
                    field(Ext_CatchAltQtys; Rec."Catch Alternate Qtys.") { ApplicationArea = All; }
                    field(Ext_AltQtyTolerancePct; Rec."Alternate Qty. Tolerance %") { ApplicationArea = All; }
                    field(Ext_QtyOnHandAlt; Rec."Quantity on Hand (Alt.)") { ApplicationArea = All; }
                    field(Ext_NetInvoicedQtyAlt; Rec."Net Invoiced Qty. (Alt.)") { ApplicationArea = All; }
                    field(Ext_ProperShippingName; Rec."Proper Shipping Name") { ApplicationArea = All; }
                    field(Ext_PartNo; Rec."Part No.") { ApplicationArea = All; }
                    field(Ext_ESHA; Rec."ESHA Code") { ApplicationArea = All; }
                    field(Ext_IngredientWeight; Rec."Ingredient Weight") { ApplicationArea = All; }
                    field(Ext_IngredientMeasure; Rec."Ingredient Measure") { ApplicationArea = All; }
                    field(Ext_HasNutrition; Rec."Has Nutritional Data") { ApplicationArea = All; }
                    field(Ext_CommodityCostItem; Rec."Commodity Cost Item") { ApplicationArea = All; }
                    field(Ext_CommPaymentClass; Rec."Comm. Payment Class Code") { ApplicationArea = All; }
                    field(Ext_NearZeroQtyValue; Rec."Near-Zero Qty. Value") { ApplicationArea = All; }
                    field(Ext_CaseCountPack; Rec."Case Count/Pack") { ApplicationArea = All; }
                    field(Ext_CaseGrossWgt; Rec."Case Gross Weight") { ApplicationArea = All; }
                    field(Ext_CaseNetWgt; Rec."Case Net Weight") { ApplicationArea = All; }
                    field(Ext_CasesPerLayer; Rec."Cases Per Layer") { ApplicationArea = All; }
                    field(Ext_CasesPerPallet; Rec."Cases Per Pallet") { ApplicationArea = All; }
                    field(Ext_MaxCasesPerPallet; Rec."Max Cases Per Pallet") { ApplicationArea = All; }
                    field(Ext_Cubic; Rec.Cubic) { ApplicationArea = All; }
                    field(Ext_CaseDepth; Rec."Case Depth") { ApplicationArea = All; }
                    field(Ext_CaseWidth; Rec."Case Width") { ApplicationArea = All; }
                    field(Ext_CaseHeight; Rec."Case Height") { ApplicationArea = All; }
                    field(Ext_CaseNetWgtKG; Rec."Case Net Weight KG") { ApplicationArea = All; }
                    field(Ext_CaseGrossWgtKG; Rec."Case Gross Weight KG") { ApplicationArea = All; }
                    field(Ext_CaseCrushedWgt; Rec."Case Crushed Weight") { ApplicationArea = All; }
                    field(Ext_ItemDepth; Rec."Item Depth") { ApplicationArea = All; }
                    field(Ext_ItemWidth; Rec."Item Width") { ApplicationArea = All; }
                    field(Ext_ItemHeight; Rec."Item Height") { ApplicationArea = All; }
                    field(Ext_ItemCube; Rec."Item Cube") { ApplicationArea = All; }
                    field(Ext_CaseUPC; Rec."Case UPC") { ApplicationArea = All; }
                    field(Ext_CaseGTIN; Rec."Case GTIN") { ApplicationArea = All; }
                    field(Ext_RWItem; Rec."RW Item") { ApplicationArea = All; }
                    field(Ext_MeatCertRequired; Rec."Meat Certificate Required") { ApplicationArea = All; }
                    field(Ext_MeatEstablishment; Rec."Meat Establishment") { ApplicationArea = All; }
                    field(Ext_Manufacturer; Rec.Manufacturer) { ApplicationArea = All; }
                    field(Ext_ManufacturerAddress; Rec."Manufacturer Address") { ApplicationArea = All; }
                    field(Ext_ManufacturedShelfLife; Rec."Manufactured Shelf Life") { ApplicationArea = All; }
                    field(Ext_ManufacturerPlant; Rec."Manufacturer Plant") { ApplicationArea = All; }
                    field(Ext_ManufacturerTaxId; Rec."Manufacturer Tax ID") { ApplicationArea = All; }
                    field(Ext_AMSPlantNo; Rec."AMS Plant Number") { ApplicationArea = All; }
                    field(Ext_ASIAPlantNo; Rec."ASIA Plant Number") { ApplicationArea = All; }
                    field(Ext_CostaRicaPlantNo; Rec."Costa Rica Plant Number") { ApplicationArea = All; }
                    field(Ext_StatePlantNo; Rec."State Plant Number") { ApplicationArea = All; }
                    field(Ext_AMSCertificate; Rec."AMS Certificate") { ApplicationArea = All; }
                    field(Ext_VendorGuarShelfLife; Rec."Vendor Guar. Shelf Life") { ApplicationArea = All; }
                    field(Ext_CustomerGuarShelfLife; Rec."Customer Guar. Shelf Life") { ApplicationArea = All; }
                    field(Ext_BrandCategory; Rec."Brand Category") { ApplicationArea = All; }
                    field(Ext_MasterCategory; Rec."Master Category") { ApplicationArea = All; }
                    field(Ext_Category; Rec.Category) { ApplicationArea = All; }
                    field(Ext_SubCategory; Rec."Sub Category") { ApplicationArea = All; }
                    field(Ext_SalesChannel; Rec."Sales Channel") { ApplicationArea = All; }
                    field(Ext_FormatPackaging; Rec."Format Packaging") { ApplicationArea = All; }
                    field(Ext_HTSCode; Rec."HTS Code") { ApplicationArea = All; }
                }

                // ===== E-Commerce =====
                group(Ext_ECommerce) { Caption = 'E-Commerce'; }

                // ===== BizTalk =====
                group(Ext_BizTalk)
                {
                    Caption = 'BizTalk';
                    field(Ext_GainesvilleEstNo; Rec."Gainesville-USDA Plant Est No.") { ApplicationArea = All; }
                    field(Ext_WashAMSPlantNo; Rec."Wash-AMS Plant No.") { ApplicationArea = All; }
                    field(Ext_AMSPlantList; Rec."AMS-Plant List") { ApplicationArea = All; }
                    field(Ext_FDAPlantEstNo; Rec."FDA Plant Est. No.") { ApplicationArea = All; }
                    field(Ext_CommonItemNo; Rec."Common Item No.") { ApplicationArea = All; }
                }

                // ===== Warehouse =====
                group(Ext_Warehouse)
                {
                    Caption = 'Warehouse';

                    field(Ext_SpecialEquipmentCode; Rec."Special Equipment Code") { ApplicationArea = All; }
                    field(Ext_PutawayTemplateCode; Rec."Put-away Template Code") { ApplicationArea = All; }
                    field(Ext_PutawayUOMCode; Rec."Put-away Unit of Measure Code") { ApplicationArea = All; }
                    field(Ext_PhysInvtCountingPeriodCode; Rec."Phys Invt Counting Period Code") { ApplicationArea = All; }
                    field(Ext_LastPhysInvtDate; Rec."Last Phys. Invt. Date") { ApplicationArea = All; }
                    field(Ext_LastCountingPeriodUpdate; Rec."Last Counting Period Update") { ApplicationArea = All; }
                    field(Ext_NextCountingStartDate; Rec."Next Counting Start Date") { ApplicationArea = All; }
                    field(Ext_NextCountingEndDate; Rec."Next Counting End Date") { ApplicationArea = All; }
                    field(Ext_IdentifierCode; Rec."Identifier Code") { ApplicationArea = All; }
                    field(Ext_UseCrossDocking; Rec."Use Cross-Docking") { ApplicationArea = All; }
                    field(Ext_ReplenishmentNotRequired; Rec."Replenishment Not Required") { ApplicationArea = All; }
                    field(Ext_ReplenishmentUOMCode; Rec."Replenishment UOM Code") { ApplicationArea = All; }
                    field(Ext_ReplenishmentType; Rec."Replenishment Type") { ApplicationArea = All; }
                    field(Ext_ReplenishmentAreasExist; Rec."Replenishment Areas Exist") { ApplicationArea = All; }
                    field(Ext_FixedProdBinsExist; Rec."Fixed Prod. Bins Exist") { ApplicationArea = All; }
                    field(Ext_PickClassCode; Rec."Pick Class Code") { ApplicationArea = All; }
                }

                // ===== Export Documents =====
                group(Ext_ExportDocuments)
                {
                    Caption = 'Export Documents';

                    field(Ext_HACCPCode; Rec."HACCP Category Code") { ApplicationArea = All; }
                    field(Ext_Species; Rec.Species) { ApplicationArea = All; }
                    field(Ext_MaturityLess30; Rec."Maturity Less Then 30 Months") { ApplicationArea = All; }
                    field(Ext_FrozenShelfStable; Rec."Frozen Shelf Stable") { ApplicationArea = All; }
                    field(Ext_TypeOfPackagesInLot; Rec."Type Of Packages in Lot") { ApplicationArea = All; }
                    field(Ext_ShippingIdMarks; Rec."Shipping Identification Marks") { ApplicationArea = All; }
                    field(Ext_HazmatItems; Rec."Hazmat Items") { ApplicationArea = All; }
                    field(Ext_EstNoOnProduct; Rec."Est. No. on Product") { ApplicationArea = All; }
                }
            }
        }

        // New, visible fast tab for Specifications
        addlast(Content)
        {
            group(Ext_SpecificationsFastTab)
            {
                Caption = 'Specifications';

                group(Col1)
                {
                    ShowCaption = false;
                    field(Ext_WeightUOM2; Rec."Weight UOM") { ApplicationArea = All; }
                    field(Ext_VolumeUOM2; Rec."Volume UOM") { ApplicationArea = All; }
                    field(Ext_Density2; Rec.Density) { ApplicationArea = All; Caption = 'Density'; }
                    field(Ext_SpecificGravity2; Rec."Specific Gravity") { ApplicationArea = All; }
                    field(Ext_ChemCompApproved2; Rec."Chemical Composition Approved") { ApplicationArea = All; }
                    field(Ext_MSDSNo2; Rec."MSDS No.") { ApplicationArea = All; }
                    field(Ext_AltUOM2; Rec."Alternate Unit of Measure") { ApplicationArea = All; }
                    field(Ext_CostingUnit2; Rec."Costing Unit") { ApplicationArea = All; }
                    field(Ext_PricingUnit2; Rec."Pricing Unit") { ApplicationArea = All; }
                    field(Ext_CatchAltQtys2; Rec."Catch Alternate Qtys.") { ApplicationArea = All; }
                    field(Ext_AltQtyTolerancePct2; Rec."Alternate Qty. Tolerance %") { ApplicationArea = All; }
                    field(Ext_QtyOnHandAlt2; Rec."Quantity on Hand (Alt.)") { ApplicationArea = All; }
                    field(Ext_NetInvoicedQtyAlt2; Rec."Net Invoiced Qty. (Alt.)") { ApplicationArea = All; }
                    field(Ext_ProperShippingName2; Rec."Proper Shipping Name") { ApplicationArea = All; }
                    field(Ext_PartNo2; Rec."Part No.") { ApplicationArea = All; }
                    field(Ext_ESHA2; Rec."ESHA Code") { ApplicationArea = All; }
                    field(Ext_IngredientWeight2; Rec."Ingredient Weight") { ApplicationArea = All; }
                    field(Ext_IngredientMeasure2; Rec."Ingredient Measure") { ApplicationArea = All; }
                    field(Ext_HasNutrition2; Rec."Has Nutritional Data") { ApplicationArea = All; }
                    field(Ext_CommodityCostItem2; Rec."Commodity Cost Item") { ApplicationArea = All; }
                    field(Ext_CommPaymentClass2; Rec."Comm. Payment Class Code") { ApplicationArea = All; }
                    field(Ext_NearZeroQtyValue2; Rec."Near-Zero Qty. Value") { ApplicationArea = All; }
                }

                group(Col2)
                {
                    ShowCaption = false;
                    field(Ext_CaseCountPack2; Rec."Case Count/Pack") { ApplicationArea = All; }
                    field(Ext_CaseGrossWgt2; Rec."Case Gross Weight") { ApplicationArea = All; }
                    field(Ext_CaseNetWgt2; Rec."Case Net Weight") { ApplicationArea = All; }
                    field(Ext_CasesPerLayer2; Rec."Cases Per Layer") { ApplicationArea = All; }
                    field(Ext_CasesPerPallet2; Rec."Cases Per Pallet") { ApplicationArea = All; }
                    field(Ext_MaxCasesPerPallet2; Rec."Max Cases Per Pallet") { ApplicationArea = All; }
                    field(Ext_Cubic2; Rec.Cubic) { ApplicationArea = All; }
                    field(Ext_CaseDepth2; Rec."Case Depth") { ApplicationArea = All; }
                    field(Ext_CaseWidth2; Rec."Case Width") { ApplicationArea = All; }
                    field(Ext_CaseHeight2; Rec."Case Height") { ApplicationArea = All; }
                    field(Ext_CaseNetWgtKG2; Rec."Case Net Weight KG") { ApplicationArea = All; }
                    field(Ext_CaseGrossWgtKG2; Rec."Case Gross Weight KG") { ApplicationArea = All; }
                    field(Ext_CaseCrushedWgt2; Rec."Case Crushed Weight") { ApplicationArea = All; }
                    field(Ext_ItemDepth2; Rec."Item Depth") { ApplicationArea = All; }
                    field(Ext_ItemWidth2; Rec."Item Width") { ApplicationArea = All; }
                    field(Ext_ItemHeight2; Rec."Item Height") { ApplicationArea = All; }
                    field(Ext_ItemCube2; Rec."Item Cube") { ApplicationArea = All; }
                    field(Ext_CaseUPC2; Rec."Case UPC") { ApplicationArea = All; }
                    field(Ext_CaseGTIN2; Rec."Case GTIN") { ApplicationArea = All; }
                    field(Ext_RWItem2; Rec."RW Item") { ApplicationArea = All; }
                    field(Ext_MeatCertRequired2; Rec."Meat Certificate Required") { ApplicationArea = All; }
                    field(Ext_MeatEstablishment2; Rec."Meat Establishment") { ApplicationArea = All; }
                    field(Ext_Manufacturer2; Rec.Manufacturer) { ApplicationArea = All; }
                    field(Ext_ManufacturerAddress2; Rec."Manufacturer Address") { ApplicationArea = All; }
                    field(Ext_ManufacturedShelfLife2; Rec."Manufactured Shelf Life") { ApplicationArea = All; }
                    field(Ext_ManufacturerPlant2; Rec."Manufacturer Plant") { ApplicationArea = All; }
                    field(Ext_ManufacturerTaxId2; Rec."Manufacturer Tax ID") { ApplicationArea = All; }
                    field(Ext_AMSPlantNo2; Rec."AMS Plant Number") { ApplicationArea = All; }
                    field(Ext_ASIAPlantNo2; Rec."ASIA Plant Number") { ApplicationArea = All; }
                    field(Ext_CostaRicaPlantNo2; Rec."Costa Rica Plant Number") { ApplicationArea = All; }
                    field(Ext_StatePlantNo2; Rec."State Plant Number") { ApplicationArea = All; }
                    field(Ext_AMSCertificate2; Rec."AMS Certificate") { ApplicationArea = All; }
                    field(Ext_VendorGuarShelfLife2; Rec."Vendor Guar. Shelf Life") { ApplicationArea = All; }
                    field(Ext_CustomerGuarShelfLife2; Rec."Customer Guar. Shelf Life") { ApplicationArea = All; }
                    field(Ext_BrandCategory2; Rec."Brand Category") { ApplicationArea = All; }
                    field(Ext_MasterCategory2; Rec."Master Category") { ApplicationArea = All; }
                    field(Ext_Category2; Rec.Category) { ApplicationArea = All; }
                    field(Ext_SubCategory2; Rec."Sub Category") { ApplicationArea = All; }
                    field(Ext_SalesChannel2; Rec."Sales Channel") { ApplicationArea = All; }
                    field(Ext_FormatPackaging2; Rec."Format Packaging") { ApplicationArea = All; }
                    field(Ext_HTSCode2; Rec."HTS Code") { ApplicationArea = All; }
                }
            }
        }
    }
}