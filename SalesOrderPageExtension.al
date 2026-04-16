pageextension 50742 "Sales Order Ext" extends "Sales Order" //42
{
    // No layout changes included here.

    actions
    {
        // ===== NAVIGATION =====
        addlast(Navigation)
        {
            group(OrderExt)
            {
                Caption = 'O&rder';
                action(SO_StatisticsExt) { Caption = 'Statistics'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Statistics'); end; }
                action(SO_CardExt) { Caption = 'Card'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Card'); end; }
                action(SO_DimensionsExt) { Caption = 'Dimensions'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Dimensions'); end; }
                action(SO_ApprovalsExt) { Caption = 'A&pprovals'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approvals'); end; }
                action(SO_CommentsExt) { Caption = 'Co&mments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
                action(SO_CCTransLogExt) { Caption = 'Credit Cards Transaction Lo&g Entries'; ApplicationArea = All; trigger OnAction() begin Message('TODO: CC Log'); end; }
                action(SO_AssemblyOrdersExt) { Caption = 'Assembly Orders'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Assembly Orders'); end; }
                action(SO_OrderGuideExt) { Caption = 'Order &Guide'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Order Guide'); end; }
                action(SO_AlternateQtyExt) { Caption = '&Alternate Quantities'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Alternate Quantities'); end; }
                action(SO_ContainersExt) { Caption = 'Con&tainers'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Containers'); end; }
                action(SO_ContainerOccExt) { Caption = 'Container Occupancy'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Container Occupancy'); end; }

                // 🔘 Off-Invoice Allowances (correct: uses handler which sets context, no record passed to Run)
                action(SO_OffInvoiceExt)
                {
                    Caption = 'Off-Invoice Allowances';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.RunOffInvoiceAllowances(Rec);
                    end;
                }

                action(SO_DataSheetsExt) { Caption = 'Data Sheets'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Data Sheets'); end; }
            }

            group(DynamicsCRMExt)
            {
                Caption = 'Dynamics CRM';
                action(SO_CRMOrderExt) { Caption = 'Sales Order'; ApplicationArea = All; trigger OnAction() begin Message('TODO: CRM Sales Order'); end; }
            }

            group(DocumentsExt)
            {
                Caption = 'Documents';
                action(SO_ShipmentsExt) { Caption = 'S&hipments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Shipments'); end; }
                action(SO_InvoicesExt) { Caption = 'Invoices'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Invoices'); end; }

                // 🔘 Certificate Of Origin (Report 50011)
                action(SO_CertOriginExt)
                {
                    Caption = 'Certificate Of Origin';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.RunCertificateOfOrigin(Rec);
                    end;
                }

                // 🔘 <AMS Certificate> (Report 50045)
                action(AMSWordCert)
                {
                    Caption = 'AMS Certificate (Word)';
                    ApplicationArea = All;
                    Image = Word;
                    trigger OnAction()
                    var
                        Handler: Codeunit "SO Action Handlers";
                    begin
                        Handler.RunAMSWordCert(Rec);
                    end;
                }

                // 🔘 <Meat Certificate> (Report 50016)
                action(SO_MeatCertExt)
                {
                    Caption = 'Meat Certificate';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.RunMeatCertificate(Rec);
                    end;
                }

                // 🔘 <Cover Sheets> (Report 50035)
                action(CoverSheetsExcel)
                {
                    Caption = 'Cover Sheets (Excel)';
                    ApplicationArea = All;
                    Image = Excel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.RunCoverSheets_Tabs(Rec);
                    end;
                }
            }

            group(WarehouseNavExt)
            {
                Caption = 'Warehouse';
                action(SO_PutPickLinesExt) { Caption = 'In&vt. Put-away/Pick Lines'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Put-away/Pick Lines'); end; }
                action(SO_WhseShipmentLinesExt) { Caption = 'Whse. Shipment Lines'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Whse. Shipment Lines'); end; }
            }

            group(PrepaymentNavExt)
            {
                Caption = 'Prepayment';
                action(SO_PrepayInvoicesExt) { Caption = 'Prepa&yment Invoices'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Prepayment Invoices'); end; }
                action(SO_PrepayCreditMemosExt) { Caption = 'Prepayment Credi&t Memos'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Prepayment Credit Memos'); end; }
            }
        }

        // ===== PROCESSING =====
        addlast(Processing)
        {
            group(ApprovalExt)
            {
                Caption = 'Approval';
                action(SO_ApproveExt) { Caption = 'Approve'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approve'); end; }
                action(SO_RejectExt) { Caption = 'Reject'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reject'); end; }
                action(SO_DelegateExt) { Caption = 'Delegate'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Delegate'); end; }
                action(SO_CommentsActExt) { Caption = 'Comments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
            }

            group(ReleaseExt)
            {
                Caption = 'Release';
                action(SO_ReleaseExt) { Caption = 'Re&lease'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Release'); end; }
                action(SO_ReopenExt) { Caption = 'Re&open'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reopen'); end; }
            }

            group(FunctionsExt)
            {
                Caption = 'F&unctions';
                action(SO_CalcInvDiscExt) { Caption = 'Calculate &Invoice Discount'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Invoice Discount'); end; }
                action(SO_CalcFreightExt) { Caption = 'Calculate &Freight'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Freight'); end; }
                action(SO_GetStdCodesExt) { Caption = 'Get St&d. Cust. Sales Codes'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Std Cust Sales Codes'); end; }
                action(SO_CopyDocExt) { Caption = 'Copy Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Copy Document'); end; }
                action(SO_MoveNegLinesExt) { Caption = 'Move Negative Lines'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Move Negative Lines'); end; }
                action(SO_ArchiveDocExt) { Caption = 'Archi&ve Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Archive Document'); end; }
                action(SO_SendICConfExt) { Caption = 'Send IC Sales Order Cnfmn.'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Send IC Confirmation'); end; }
                action(SO_SettlementExt) { Caption = 'Settlement'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Settlement'); end; }
                action(SO_DeleteSOLinkExt) { Caption = 'Delete Special Order Link'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Delete Special Order Link'); end; }
                separator(SO_SeparatorFn1) { }
                action(SO_CreatePOsExt) { Caption = 'Create Purchase Order(s)'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create POs'); end; }

                // 🔘 <Auto Assign Lot No.>
                action(SO_AutoAssignLotExt)
                {
                    Caption = 'Auto Assign Lot No.';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.AutoAssignLot(Rec);
                    end;
                }

                action(SO_UpdateSPersonExt) { Caption = 'Update Salesperson on SO'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Update Salesperson'); end; }

                // 🔘 <Verify Original Qty. Price>
                action(SO_VerifyQtyPriceExt)
                {
                    Caption = 'Verify Original Qty. Price';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.VerifyOriginalQtyPrice(Rec);
                    end;
                }

                // 🔘 Apply Promo Code
                action(SO_ApplyPromoExt)
                {
                    Caption = 'Apply Promo Code';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        SOHandlers: Codeunit "SO Action Handlers";
                    begin
                        SOHandlers.ApplyPromoCode(Rec);
                    end;
                }
            }

            group(IncomingDocumentExt)
            {
                Caption = 'Incoming Document';
                action(SO_ViewIncomingExt) { Caption = 'View Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: View Incoming'); end; }
                action(SO_SelectIncomingExt) { Caption = 'Select Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Select Incoming'); end; }
                action(SO_CreateIncomingExt) { Caption = 'Create Incoming Document from File'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create Incoming From File'); end; }
                action(SO_RemoveIncomingExt) { Caption = 'Remove Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove Incoming'); end; }
            }

            group(PlanExt)
            {
                Caption = 'Plan';
                action(SO_OrderPromisingExt) { Caption = 'Order &Promising'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Order Promising'); end; }
                action(SO_DemandOverviewExt) { Caption = 'Demand Overview'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Demand Overview'); end; }
                action(SO_PlanningExt) { Caption = 'Pla&nning'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Planning'); end; }
            }

            group(RequestApprovalExt)
            {
                Caption = 'Request Approval';
                action(SO_SendApprovalExt) { Caption = 'Send A&pproval Request'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Send Approval'); end; }
                action(SO_CancelApprovalExt) { Caption = 'Cancel Approval Re&quest'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Cancel Approval'); end; }
            }

            group(CreditCardExt)
            {
                Caption = 'Credit Card';
                action(SO_AuthorizeExt) { Caption = 'Authorize'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Authorize'); end; }
                action(SO_VoidAuthorizeExt) { Caption = 'Void A&uthorize'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Void Authorize'); end; }
            }

            group(WarehouseProcExt)
            {
                Caption = 'Warehouse';
                action(SO_CreatePutPickExt) { Caption = 'Create Inventor&y Put-away/Pick'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create Inv Put-away/Pick'); end; }
                action(SO_CreateWhseShipExt) { Caption = 'Create &Whse. Shipment'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create Whse Shipment'); end; }
            }

            group(PostingExt)
            {
                Caption = 'P&osting';
                action(SO_PostExt) { Caption = 'P&ost'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post'); end; }
                action(SO_PostPrintExt) { Caption = 'Post and &Print'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Print'); end; }
                action(SO_PostEmailExt) { Caption = 'Post and Email'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Email'); end; }
                action(SO_TestReportExt) { Caption = 'Test Report'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Test Report'); end; }
                action(SO_PostBatchExt) { Caption = 'Post &Batch'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Batch'); end; }
                action(SO_RemoveFromJQExt) { Caption = 'Remove From Job Queue'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove From Job Queue'); end; }
                action(SO_PreviewPostingExt) { Caption = 'Preview Posting'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Preview Posting'); end; }
            }

            group(PrepaymentProcExt)
            {
                Caption = 'Prepa&yment';
                action(SO_PrepayTestExt) { Caption = 'Prepayment &Test Report'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Prepayment Test'); end; }
                action(SO_PrepayPostInvExt) { Caption = 'Post Prepayment &Invoice'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Prepmt Invoice'); end; }
                action(SO_PrepayPostPrintInvExt) { Caption = 'Post and Print Prepmt. Invoic&e'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post+Print Prepmt Invoice'); end; }
                action(SO_PrepayPostCrMemoExt) { Caption = 'Post Prepayment &Credit Memo'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Prepmt CM'); end; }
                action(SO_PrepayPostPrintCrExt) { Caption = 'Post and Print Prepmt. Cr. Mem&o'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post+Print Prepmt CM'); end; }
            }

            group(PrintExt)
            {
                Caption = '&Print';
                action(SO_WorkOrderExt) { Caption = 'Work Order'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Work Order'); end; }
                action(SO_PickTicketExt) { Caption = 'Pick Ticket'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Pick Ticket'); end; }
                action(SO_PickInstructionExt) { Caption = 'Pick Instruction'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Pick Instruction'); end; }
                group(OrderConfirmationExt)
                {
                    Caption = '&Order Confirmation';
                    action(SO_EmailConfExt) { Caption = 'Email Confirmation'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Email Confirmation'); end; }
                    action(SO_PrintConfExt)
                    {
                        Caption = 'Print Confirmation';
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            SalesHeaderFilter: Record "Sales Header";
                        begin
                            // Start from the current record
                            SalesHeaderFilter.Reset();
                            SalesHeaderFilter.SetRange("Document Type", Rec."Document Type");
                            SalesHeaderFilter.SetRange("No.", Rec."No.");
                            SalesHeaderFilter.SetRange("Sell-to Customer No.", Rec."Sell-to Customer No.");

                            // Run report 50000 with these preset filters
                            Report.RunModal(50000, true, true, SalesHeaderFilter);
                        end;
                    }
                    action(SO_SalesOrderAsiaExt) { Caption = 'Sales Order Asia'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Sales Order Asia'); end; }
                }
            }
        }

        // ===== REPORTING =====
        addlast(Reporting)
        {
            group(ReportsExt)
            {
                Caption = 'Reports';
                action(SO_DropShipStatusExt) { Caption = 'Drop Shipment Status'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Drop Shipment Status'); end; }
                action(SO_PickListByOrderExt) { Caption = 'Picking List by Order'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Picking List by Order'); end; }
                action(SO_SendMailExt) { Caption = '<sendMail>'; ApplicationArea = All; trigger OnAction() begin Message('TODO: sendMail'); end; }
            }
        }
    }
}