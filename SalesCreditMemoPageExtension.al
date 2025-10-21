pageextension 50744 "Sales Credit Memo Ext" extends "Sales Credit Memo" //44
{
    layout
    {
        addlast(Content)
        {
            group(GeneralFastTabExt)
            {
                Caption = 'General';
                field("No._Ext"; Rec."No.") { Caption = '<No.>'; }
                field("Sell-to Customer No._Ext"; Rec."Sell-to Customer No.") { Caption = '<Sell-to Customer No.>'; }
                field("Sell-to Contact No._Ext"; Rec."Sell-to Contact No.") { Caption = '<Sell-to Contact No.'; }
                field("Sell-to Customer Name_Ext"; Rec."Sell-to Customer Name") { Caption = '<Sell-to Customer Name>'; }
                field("Sell-to Address_Ext"; Rec."Sell-to Address") { Caption = '<Sell-to Address>'; }
                field("Sell-to Address 2_Ext"; Rec."Sell-to Address 2") { Caption = '<Sell-to Address 2>'; }
                field("Sell-to City_Ext"; Rec."Sell-to City") { Caption = '<Sell-to City>'; }
                field("Sell-to County_Ext"; Rec."Sell-to County") { Caption = 'Sell-to State / ZIP Code'; }
                field("Sell-to Post Code_Ext"; Rec."Sell-to Post Code") { Caption = '<Sell-to ZIP Code>'; }
                field("Sell-to Contact_Ext"; Rec."Sell-to Contact") { Caption = '<Sell-to Contact>'; }
                field("Your Reference_Ext"; Rec."Your Reference") { Caption = '<Your Reference>'; }
                field("Posting Description_Ext"; Rec."Posting Description") { Caption = '<Posting Description>'; }
                field("Posting Date_Ext"; Rec."Posting Date") { Caption = '<Posting Date>'; }
                field("Document Date_Ext"; Rec."Document Date") { Caption = '<Document Date>'; }
                field("Incoming Document Entry No._Ext"; Rec."Incoming Document Entry No.") { Caption = '<Incoming Document Entry No.>'; }
                field("External Document No._Ext"; Rec."External Document No.") { Caption = '<External Document No.'; }
                field("Salesperson Code_Ext"; Rec."Salesperson Code") { Caption = '<Salesperson Code>'; }
                field("Campaign No._Ext"; Rec."Campaign No.") { Caption = '<Campaign No.'; }
                field("Promo Sales Invoice_Ext"; Rec."Promo Sales Invoice") { Caption = '<Promo Sales Invoice>'; }
                field("Responsibility Center_Ext"; Rec."Responsibility Center") { Caption = '<CSR>'; }
                field("Assigned User ID_Ext"; Rec."Assigned User ID") { Caption = '<Assigned User ID>'; }
                field("Job Queue Status_Ext"; Rec."Job Queue Status") { Caption = '<Job Queue Status>'; }
                field("Status_Ext"; Rec.Status) { Caption = '<Status>'; }
            }

            group(InvoicingFastTabExt)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No._Ext"; Rec."Bill-to Customer No.") { Caption = '<Bill-to Customer No.'; }
                field("Bill-to Contact No._Ext"; Rec."Bill-to Contact No.") { Caption = '<Bill-to Contact No.'; }
                field("Bill-to Name_Ext"; Rec."Bill-to Name") { Caption = '<Name>'; }
                field("Bill-to Address_Ext"; Rec."Bill-to Address") { Caption = '<Address>'; }
                field("Bill-to Address 2_Ext"; Rec."Bill-to Address 2") { Caption = '<Address 2>'; }
                field("Bill-to City_Ext"; Rec."Bill-to City") { Caption = '<City>'; }
                field("Bill-to County_Ext"; Rec."Bill-to County") { Caption = 'State / ZIP Code'; }
                field("Bill-to Post Code_Ext"; Rec."Bill-to Post Code") { Caption = '<ZIP Code>'; }
                field("Bill-to Contact_Ext"; Rec."Bill-to Contact") { Caption = '<Contact>'; }
                field("Contract Items Only_Ext"; Rec."Contract Items Only") { Caption = '<Contract Items Only>'; }
                field("Shortcut Dimension 1 Code_Ext"; Rec."Shortcut Dimension 1 Code") { Caption = '<Shortcut Dimension 1 Code>'; }
                field("Shortcut Dimension 2 Code_Ext"; Rec."Shortcut Dimension 2 Code") { Caption = '<Shortcut Dimension 2 Code>'; }
                field("Payment Terms Code_Ext"; Rec."Payment Terms Code") { Caption = '<Payment Terms Code>'; }
                field("Due Date_Ext"; Rec."Due Date") { Caption = '<Due Date>'; }
                field("Payment Discount %_Ext"; Rec."Payment Discount %") { Caption = '<Payment Discount %>'; }
                field("Pmt. Discount Date_Ext"; Rec."Pmt. Discount Date") { Caption = '<Pmt. Discount Date>'; }
                field("Payment Method Code_Ext"; Rec."Payment Method Code") { Caption = '<Payment Method Code>'; }
                field("Tax Area Code_Ext"; Rec."Tax Area Code") { Caption = '<Tax Area Code>'; }
                field("Tax Liable_Ext"; Rec."Tax Liable") { Caption = '<Tax Liable>'; }
                // Removed: "Credit Card No." and GetCreditcardNumber (not in standard Sales Header)
                field("FOB Pricing_Ext"; Rec."FOB Pricing") { Caption = '<FOB Pricing>'; }
            }

            group(ShippingFastTabExt)
            {
                Caption = 'Shipping';
                field("Ship-to Name_Ext"; Rec."Ship-to Name") { Caption = '<Ship-to Name>'; }
                field("Ship-to Address_Ext"; Rec."Ship-to Address") { Caption = '<Ship-to Address>'; }
                field("Ship-to Address 2_Ext"; Rec."Ship-to Address 2") { Caption = '<Ship-to Address 2>'; }
                field("Ship-to City_Ext"; Rec."Ship-to City") { Caption = '<Ship-to City>'; }
                field("Ship-to County_Ext"; Rec."Ship-to County") { Caption = 'Ship-to State / ZIP Code'; }
                field("Ship-to Post Code_Ext"; Rec."Ship-to Post Code") { Caption = '<Ship-to ZIP Code>'; }
                field("Ship-to Contact_Ext"; Rec."Ship-to Contact") { Caption = '<Ship-to Contact>'; }
                field("Ship-to UPS Zone_Ext"; Rec."Ship-to UPS Zone") { Caption = '<Ship-to UPS Zone>'; }
                field("Location Code_Ext"; Rec."Location Code") { Caption = '<Location Code>'; }
                field("Shipment Date_Ext"; Rec."Shipment Date") { Caption = '<Shipment Date>'; }
            }

            group(ForeignTradeFastTabExt)
            {
                Caption = 'Foreign Trade';
                field("Currency Code_Ext"; Rec."Currency Code") { Caption = '<Currency Code>'; }
                field("EU 3-Party Trade_Ext"; Rec."EU 3-Party Trade") { Caption = '<EU 3-Party Trade>'; }
                field("Transaction Type_Ext"; Rec."Transaction Type") { Caption = '<Transaction Type>'; }
                field("Transaction Specification_Ext"; Rec."Transaction Specification") { Caption = '<Transaction Specification>'; }
                field("Transport Method_Ext"; Rec."Transport Method") { Caption = '<Transport Method>'; }
                field("Exit Point_Ext"; Rec."Exit Point") { Caption = '<Exit Point>'; }
                field("Area_Ext"; Rec.Area) { Caption = '<Area>'; }
            }

            group(ApplicationFastTabExt)
            {
                Caption = 'Application';
                field("Applies-to Doc. Type_Ext"; Rec."Applies-to Doc. Type") { Caption = '<Applies-to Doc. Type>'; }
                field("Applies-to Doc. No._Ext"; Rec."Applies-to Doc. No.") { Caption = '<Applies-to Doc. No.'; }
                field("Applies-to ID_Ext"; Rec."Applies-to ID") { Caption = '<Applies-to ID>'; }
            }
        }
    }

    actions
    {
        addlast(Navigation)
        {
            group(CreditMemoGrpNavExt)
            {
                Caption = '&Credit Memo';
                action(CM_Statistics) { Caption = 'Statistics'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Statistics'); end; }
                action(CM_Customer) { Caption = 'Customer'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Customer'); end; }
                action(CM_Comments) { Caption = 'Co&mments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
                action(CM_Dimensions) { Caption = 'Dimensions'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Dimensions'); end; }
                action(CM_Approvals) { Caption = 'Approvals'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approvals'); end; }
                action(CM_ApplyPromo) { Caption = '<Apply Promo>'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Apply Promo'); end; }
            }

            group(CreditCardGrpNavExt)
            {
                Caption = 'Credit Card';
                action(CM_CCLogEntries) { Caption = 'Credit Cards Transaction Lo&g Entries'; ApplicationArea = All; trigger OnAction() begin Message('TODO: CC Log Entries'); end; }
            }
        }

        addlast(Processing)
        {
            group(CM_ApprovalGrpExt)
            {
                Caption = 'Approval';
                action(CM_Approve) { Caption = 'Approve'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Approve'); end; }
                action(CM_Reject) { Caption = 'Reject'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reject'); end; }
                action(CM_Delegate) { Caption = 'Delegate'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Delegate'); end; }
                action(CM_CommentsAct) { Caption = 'Comments'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Comments'); end; }
            }

            group(CM_ReleaseGrpExt)
            {
                Caption = 'Release';
                action(CM_Release) { Caption = 'Re&lease'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Release'); end; }
                action(CM_Reopen) { Caption = 'Re&open'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Reopen'); end; }
            }

            group(CM_FunctionsGrpExt)
            {
                Caption = 'F&unctions';
                action(CM_GetPostedLinesToReverse) { Caption = 'Get Posted Doc&ument Lines to Reverse'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Posted Lines to Reverse'); end; }
                action(CM_CalcInvDisc) { Caption = 'Calculate &Invoice Discount'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Invoice Discount'); end; }
                action(CM_CalcFreight) { Caption = 'Calculate &Freight'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Calc Freight'); end; }
                separator(CM_Sep113) { }
                action(CM_ApplyEntries) { Caption = 'Apply Entries'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Apply Entries'); end; }
                separator(CM_Sep126) { }
                action(CM_GetStdCustCodes) { Caption = 'Get St&d. Cust. Sales Codes'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Get Std Cust Codes'); end; }
                separator(CM_Sep128) { }
                action(CM_CopyDocument) { Caption = 'Copy Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Copy Document'); end; }
                action(CM_MoveNegativeLines) { Caption = 'Move Negative Lines'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Move Negative Lines'); end; }
            }

            group(CM_IncomingDocGrpExt)
            {
                Caption = 'Incoming Document';
                action(CM_ViewIncoming) { Caption = 'View Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: View Incoming Document'); end; }
                action(CM_SelectIncoming) { Caption = 'Select Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Select Incoming Document'); end; }
                action(CM_CreateIncoming) { Caption = 'Create Incoming Document from File'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Create Incoming From File'); end; }
                action(CM_RemoveIncoming) { Caption = 'Remove Incoming Document'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove Incoming Document'); end; }
            }

            group(CM_PostingGrpExt)
            {
                Caption = 'P&osting';
                action(CM_Post) { Caption = 'P&ost'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post'); end; }
                action(CM_TestReport) { Caption = 'Test Report'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Test Report'); end; }
                action(CM_PostAndSend) { Caption = 'Post and &Send'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Send'); end; }
                action(CM_PostAndPrint) { Caption = 'Post and &Print'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Print'); end; }
                action(CM_PostAndEmail) { Caption = 'Post and Email'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post and Email'); end; }
                action(CM_PostBatch) { Caption = 'Post &Batch'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Post Batch'); end; }
                action(CM_RemoveFromJQ) { Caption = 'Remove From Job Queue'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Remove From Job Queue'); end; }
                action(CM_PreviewPosting) { Caption = 'Preview Posting'; ApplicationArea = All; trigger OnAction() begin Message('TODO: Preview Posting'); end; }
            }
        }
    }
}