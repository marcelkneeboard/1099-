pageextension 50233 "Purchase Order Ext" extends "Purchase Order" //50
{
    layout
    {
        addlast(Content)
        {
            // ===================== GENERAL =====================
            group(Ext_General)
            {
                Caption = 'General (Ext)';

                field(Ext_No; Rec."No.") { Caption = 'No.'; }
                field(Ext_BuyFromVendorNo; Rec."Buy-from Vendor No.") { Caption = 'Buy-from Vendor No.'; }
                field(Ext_BuyFromContactNo; Rec."Buy-from Contact No.") { Caption = 'Buy-from Contact No.'; }
                field(Ext_BuyFromVendorName; Rec."Buy-from Vendor Name") { Caption = 'Buy-from Vendor Name'; }
                field(Ext_BuyFromAddress; Rec."Buy-from Address") { Caption = 'Buy-from Address'; }
                field(Ext_BuyFromAddress2; Rec."Buy-from Address 2") { Caption = 'Buy-from Address 2'; }
                field(Ext_BuyFromCity; Rec."Buy-from City") { Caption = 'Buy-from City'; }
                field(Ext_BuyFromCounty; Rec."Buy-from County") { Caption = 'Buy-from County'; }
                field(Ext_BuyFromPostCode; Rec."Buy-from Post Code") { Caption = 'Buy-from Post Code'; }
                field(Ext_BuyFromContact; Rec."Buy-from Contact") { Caption = 'Buy-from Contact'; }

                field(Ext_NoOfArchivedVersions; Rec."No. of Archived Versions") { Caption = 'No. of Archived Versions'; }
                field(Ext_PostingDescription; Rec."Posting Description") { Caption = 'Posting Description'; }
                field(Ext_PostingDate; Rec."Posting Date") { Caption = 'Posting Date'; }
                field(Ext_OrderDate; Rec."Order Date") { Caption = 'Order Date'; }
                field(Ext_DocumentDate; Rec."Document Date") { Caption = 'Document Date'; }
                field(Ext_QuoteNo; Rec."Quote No.") { Caption = 'Quote No.'; }
                field(Ext_VendorOrderNo; Rec."Vendor Order No.") { Caption = 'Vendor Order No.'; }
                field(Ext_VendorShipmentNo; Rec."Vendor Shipment No.") { Caption = 'Vendor Shipment No.'; }
                field(Ext_VendorInvoiceNo; Rec."Vendor Invoice No.") { Caption = 'Vendor Invoice No.'; }
                field(Ext_OrderAddressCode; Rec."Order Address Code") { Caption = 'Order Address Code'; }
                field(Ext_PurchaserCode; Rec."Purchaser Code") { Caption = 'Purchaser Code'; }
                field(Ext_RespCenter; Rec."Responsibility Center") { Caption = 'Responsibility Center'; }
                field(Ext_AssignedUserID; Rec."Assigned User ID") { Caption = 'Assigned User ID'; }
                field(Ext_JobQueueStatus; Rec."Job Queue Status") { Caption = 'Job Queue Status'; }
                field(Ext_Status; Rec.Status) { Caption = 'Status'; }
            }

            // ===================== INVOICING =====================
            group(Ext_Invoicing)
            {
                Caption = 'Invoicing (Ext)';

                field(Ext_PayToVendorNo; Rec."Pay-to Vendor No.") { Caption = 'Pay-to Vendor No.'; }
                field(Ext_PayToContactNo; Rec."Pay-to Contact No.") { Caption = 'Pay-to Contact No.'; }
                field(Ext_PayToName; Rec."Pay-to Name") { Caption = 'Pay-to Name'; }
                field(Ext_PayToAddress; Rec."Pay-to Address") { Caption = 'Pay-to Address'; }
                field(Ext_PayToAddress2; Rec."Pay-to Address 2") { Caption = 'Pay-to Address 2'; }
                field(Ext_PayToCity; Rec."Pay-to City") { Caption = 'Pay-to City'; }
                field(Ext_PayToCounty; Rec."Pay-to County") { Caption = 'Pay-to County'; }
                field(Ext_PayToPostCode; Rec."Pay-to Post Code") { Caption = 'Pay-to Post Code'; }
                field(Ext_PayToContact; Rec."Pay-to Contact") { Caption = 'Pay-to Contact'; }

                field(Ext_ShortcutDim1; Rec."Shortcut Dimension 1 Code") { Caption = 'Shortcut Dimension 1 Code'; }
                field(Ext_ShortcutDim2; Rec."Shortcut Dimension 2 Code") { Caption = 'Shortcut Dimension 2 Code'; }

                field(Ext_PaymentTermsCode; Rec."Payment Terms Code") { Caption = 'Payment Terms Code'; }
                field(Ext_DueDate; Rec."Due Date") { Caption = 'Due Date'; }
                field(Ext_PaymentDiscPct; Rec."Payment Discount %") { Caption = 'Payment Discount %'; }
                field(Ext_PmtDiscDate; Rec."Pmt. Discount Date") { Caption = 'Pmt. Discount Date'; }

                field(Ext_TaxLiable; Rec."Tax Liable") { Caption = 'Tax Liable'; }
                field(Ext_TaxAreaCode; Rec."Tax Area Code") { Caption = 'Tax Area Code'; }
                field(Ext_TaxExemptionNo; Rec."Tax Exemption No.") { Caption = 'Tax Exemption No.'; }
                field(Ext_PaymentReference; Rec."Payment Reference") { Caption = 'Payment Reference'; }
                field(Ext_CreditorNo; Rec."Creditor No.") { Caption = 'Creditor No.'; }
            }

            // ===================== SHIPPING =====================
            group(Ext_Shipping)
            {
                Caption = 'Shipping (Ext)';

                field(Ext_ShipToName; Rec."Ship-to Name") { Caption = 'Ship-to Name'; }
                field(Ext_ShipToAddress; Rec."Ship-to Address") { Caption = 'Ship-to Address'; }
                field(Ext_ShipToAddress2; Rec."Ship-to Address 2") { Caption = 'Ship-to Address 2'; }
                field(Ext_ShipToCity; Rec."Ship-to City") { Caption = 'Ship-to City'; }
                field(Ext_ShipToCounty; Rec."Ship-to County") { Caption = 'Ship-to County'; }
                field(Ext_ShipToPostCode; Rec."Ship-to Post Code") { Caption = 'Ship-to Post Code'; }
                field(Ext_ShipToContact; Rec."Ship-to Contact") { Caption = 'Ship-to Contact'; }

                field(Ext_LocationCode; Rec."Location Code") { Caption = 'Location Code'; }
                field(Ext_InboundWhseHandlingTime; Rec."Inbound Whse. Handling Time") { Caption = 'Inbound Whse. Handling Time'; }
                field(Ext_ShipmentMethodCode; Rec."Shipment Method Code") { Caption = 'Shipment Method Code'; }
                field(Ext_LeadTimeCalculation; Rec."Lead Time Calculation") { Caption = 'Lead Time Calculation'; }

                field(Ext_RequestedReceiptDate; Rec."Requested Receipt Date") { Caption = 'Requested Receipt Date'; }
                field(Ext_PromisedReceiptDate; Rec."Promised Receipt Date") { Caption = 'Promised Receipt Date'; }
                field(Ext_ExpectedReceiptDate; Rec."Expected Receipt Date") { Caption = 'Expected Receipt Date'; }

                field(Ext_SellToCustomerNo; Rec."Sell-to Customer No.") { Caption = 'Sell-to Customer No.'; }
                field(Ext_ShipToCode; Rec."Ship-to Code") { Caption = 'Ship-to Code'; }
            }

            // ===================== FOREIGN TRADE =====================
            group(Ext_ForeignTrade)
            {
                Caption = 'Foreign Trade (Ext)';

                field(Ext_CurrencyCode; Rec."Currency Code") { Caption = 'Currency Code'; }
                field(Ext_TransactionType; Rec."Transaction Type") { Caption = 'Transaction Type'; }
                field(Ext_TransactionSpec; Rec."Transaction Specification") { Caption = 'Transaction Specification'; }
                field(Ext_TransportMethod; Rec."Transport Method") { Caption = 'Transport Method'; }
                field(Ext_EntryPoint; Rec."Entry Point") { Caption = 'Entry Point'; }
                field(Ext_Area; Rec.Area) { Caption = 'Area'; }
            }

            // ===================== PREPAYMENT =====================
            group(Ext_Prepayment)
            {
                Caption = 'Prepayment (Ext)';

                field(Ext_PrepaymentPct; Rec."Prepayment %") { Caption = 'Prepayment %'; }
                field(Ext_CompressPrepayment; Rec."Compress Prepayment") { Caption = 'Compress Prepayment'; }
                field(Ext_PrepmtPaymentTerms; Rec."Prepmt. Payment Terms Code") { Caption = 'Prepmt. Payment Terms Code'; }
                field(Ext_PrepaymentDueDate; Rec."Prepayment Due Date") { Caption = 'Prepayment Due Date'; }
                field(Ext_PrepmtPaymentDiscPct; Rec."Prepmt. Payment Discount %") { Caption = 'Prepmt. Payment Discount %'; }
                field(Ext_PrepmtPmtDiscountDate; Rec."Prepmt. Pmt. Discount Date") { Caption = 'Prepmt. Pmt. Discount Date'; }
                field(Ext_VendorCrMemoNo; Rec."Vendor Cr. Memo No.") { Caption = 'Vendor Cr. Memo No.'; }
                field(Ext_PrepmtIncludeTax; Rec."Prepmt. Include Tax") { Caption = 'Prepmt. Include Tax'; }
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            group(EDIGrp)
            {
                Caption = 'EDI';

                // ========== Action #1: Send EDI PO ==========
                action(SendEDIPOAction)
                {
                    Caption = 'Send EDI PO';
                    ApplicationArea = All;
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    var
                        PurchaseHeader: Record "Purchase Header";
                        SendEDIPO: Codeunit "Send EDI PO"; // <-- adjust to your codeunit name if different
                    begin
                        PurchaseHeader.Reset();
                        PurchaseHeader.SetRange("No.", Rec."No.");

                        if PurchaseHeader.FindFirst() then
                            SendEDIPO.SendSingleDoc(PurchaseHeader)
                        else
                            Error('Purchase Header %1 not found.', Rec."No.");
                    end;
                }

                // ========== Action #2: Import 855 Ack ==========
                action(EDIPOAcknowledgement)
                {
                    Caption = 'Import EDI 855 Ack';
                    ApplicationArea = All;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    var
                        EDIManagement: Codeunit "EDI Management"; // <-- adjust to your codeunit name if different
                    begin
                        EDIManagement.ImportEDI855Acknowledgement(Rec."No.");
                    end;
                }

                // ========== Action #3: Import 856 ASN ==========
                action(EDIPOReceive)
                {
                    Caption = 'Import EDI 856 ASN';
                    ApplicationArea = All;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EDIManagement: Codeunit "EDI Management"; // <-- adjust to your codeunit name if different
                    begin
                        EDIManagement.ImportEDI856ShipNoticeManifest(Rec."No.");
                    end;
                }

                action(Import810)
                {
                    Caption = 'Import 810';
                    ApplicationArea = All;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = XmlPort "Import PO810";
                    Visible = true;
                }

                action(Import810JF)
                {
                    Caption = 'Import 810 W Allowance Per Case';
                    ApplicationArea = All;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = XmlPort "Import PO810 W/ Allow. Per CS";
                    Visible = true;
                }



            }
        }
    }
}