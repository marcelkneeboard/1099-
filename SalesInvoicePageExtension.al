pageextension 50743 "Sales Invoice Ext" extends "Sales Invoice" //43
{
    // No layout changes included to avoid duplicate-field conflicts.

    actions
    {
        // ===== NAVIGATION (a.k.a. Related / Order area) =====
        addlast(Navigation)
        {
            group(Inv_OrderGrpExt)
            {
                Caption = '&Invoice';

                action(Inv_Statistics) { Caption = 'Statistics'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Statistics'); end; }
                action(Inv_Dimensions) { Caption = 'Dimensions'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Dimensions'); end; }
                action(Inv_Customer) { Caption = 'Customer'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Customer'); end; }
                action(Inv_Approvals) { Caption = 'Approvals'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approvals'); end; }
                action(Inv_Comments) { Caption = 'Co&mments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
                action(Inv_OffInvoiceAllowances) { Caption = 'Off-Invoice Allowances'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Off-Invoice Allowances'); end; }
                separator(Inv_Sep171) { }
            }

            group(Inv_CreditCardGrpNavExt)
            {
                Caption = 'Credit Card';
                action(Inv_CCTransLogEntries) { Caption = 'Credit Cards Transaction Lo&g Entries'; ApplicationArea = All; trigger OnAction() begin Message('TODO: CC Log Entries'); end; }
            }
        }

        // ===== PROCESSING =====
        addlast(Processing)
        {
            group(Inv_ApprovalGrpExt)
            {
                Caption = 'Approval';
                action(Inv_Approve) { Caption = 'Approve'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approve'); end; }
                action(Inv_Reject) { Caption = 'Reject'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reject'); end; }
                action(Inv_Delegate) { Caption = 'Delegate'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Delegate'); end; }
                action(Inv_CommentsAct) { Caption = 'Comments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
            }

            group(Inv_ReleaseGrpExt)
            {
                Caption = 'Release';
                action(Inv_Release) { Caption = 'Re&lease'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Release'); end; }
                action(Inv_Reopen) { Caption = 'Re&open'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reopen'); end; }
            }

            group(Inv_FunctionsGrpExt)
            {
                Caption = 'F&unctions';
                action(Inv_CalcInvoiceDiscount) { Caption = 'Calculate &Invoice Discount'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Invoice Discount'); end; }
                action(Inv_CalcFreight) { Caption = 'Calculate &Freight'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Freight'); end; }
                separator(Inv_Sep142) { }
                action(Inv_GetStdCustSalesCodes) { Caption = 'Get St&d. Cust. Sales Codes'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Std Cust Sales Codes'); end; }
                separator(Inv_Sep139) { }
                action(Inv_CopyDocument) { Caption = 'Copy Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Copy Document'); end; }
                action(Inv_MoveNegativeLines) { Caption = 'Move Negative Lines'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Move Negative Lines'); end; }
            }

            group(Inv_RequestApprovalGrpExt)
            {
                Caption = 'Request Approval';
                action(Inv_SendApprovalRequest) { Caption = 'Send A&pproval Request'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Send Approval Request'); end; }
                action(Inv_CancelApprovalRequest) { Caption = 'Cancel Approval Re&quest'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Cancel Approval Request'); end; }
            }

            group(Inv_IncomingDocGrpExt)
            {
                Caption = 'Incoming Document';
                action(Inv_ViewIncomingDocument) { Caption = 'View Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: View Incoming Document'); end; }
                action(Inv_SelectIncomingDocument) { Caption = 'Select Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Select Incoming Document'); end; }
                action(Inv_CreateIncomingFromFile) { Caption = 'Create Incoming Document from File'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create Incoming From File'); end; }
                action(Inv_RemoveIncomingDocument) { Caption = 'Remove Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove Incoming Document'); end; }
            }

            group(Inv_CreditCardGrpProcExt)
            {
                Caption = 'Credit Card';
                action(Inv_Authorize) { Caption = 'Authorize'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Authorize'); end; }
                action(Inv_VoidAuthorize) { Caption = 'Void A&uthorize'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Void Authorize'); end; }
            }

            group(Inv_PostingGrpExt)
            {
                Caption = 'P&osting';
                action(Inv_Post) { Caption = 'P&ost'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post'); end; }
                action(Inv_TestReport) { Caption = 'Test Report'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Test Report'); end; }
                action(Inv_PostAndSend) { Caption = 'Post and &Send'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Send'); end; }
                action(Inv_PostAndPrint) { Caption = 'Post and &Print'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Print'); end; }
                action(Inv_PostAndEmail) { Caption = 'Post and Email'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Email'); end; }
                action(Inv_PostBatch) { Caption = 'Post &Batch'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Batch'); end; }
                action(Inv_RemoveFromJobQueue) { Caption = 'Remove From Job Queue'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove From Job Queue'); end; }
                action(Inv_PreviewPosting) { Caption = 'Preview Posting'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Preview Posting'); end; }
            }
        }
    }
}