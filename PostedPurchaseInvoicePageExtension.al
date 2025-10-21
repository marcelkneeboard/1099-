pageextension 50138 "Posted Purch Inv Ext" extends "Posted Purchase Invoice" //128
{
    actions
    {
        // Add everything at the end of the Processing area (safe spot for header actions)
        addlast(Processing)
        {
            group(InvoiceActionsExt)
            {
                Caption = '&Invoice';

                action(StatisticsExt)
                {
                    Caption = 'Statistics';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Statistics.');
                    end;
                }

                action(CommentsExt)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Comments.');
                    end;
                }

                action(DimensionsExt)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Dimensions.');
                    end;
                }

                action(ApprovalsExt)
                {
                    Caption = 'Approvals';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Approvals.');
                    end;
                }

                action(ExtraChargesExt)
                {
                    Caption = 'E&xtra Charges';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Extra Charges.');
                    end;
                }
            }

            group(PrintNavigateExt)
            {
                Caption = 'Functions';

                action(PrintExt)
                {
                    Caption = '&Print';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Print Posted Purchase Invoice.');
                    end;
                }

                action(NavigateExt)
                {
                    Caption = '&Navigate';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Navigate.');
                    end;
                }

                // 🆕 New action: Create General Journal Line (Vendor)
                action(CreateVendorGJLineFromInv)
                {
                    Caption = 'Create G/L Journal Line (Vendor)';
                    ApplicationArea = All;
                    Image = Journal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Create a General Journal Line for this posted purchase invoice using Vendor as Account Type, including vendor, dates, document numbers, amount, balancing account, and dimensions.';

                    trigger OnAction()
                    var
                        Creator: Codeunit "Vendor GJ Line Creator"; // codeunit 50060 from earlier
                        DimPairs: Dictionary of [Text, Text];
                        DimSetEntry: Record "Dimension Set Entry";
                        VendorNo: Code[20];
                        PostingDt: Date;
                        DocNo: Code[20];
                        VendorInvNo: Code[35]; // maps the posted invoice "Vendor Invoice No."
                        Amt: Decimal;
                        DimCodeTxt: Text;
                        DimValTxt: Text;
                    begin
                        // Ensure we have the required header values
                        Rec.TestField("Buy-from Vendor No.");
                        Rec.TestField("Posting Date");
                        Rec.TestField("No.");

                        // Map fields from posted invoice header
                        VendorNo := Rec."Buy-from Vendor No.";
                        PostingDt := Rec."Posting Date";
                        DocNo := CopyStr(Rec."No.", 1, 20);
                        VendorInvNo := CopyStr(Rec."Vendor Invoice No.", 1, 35); // <-- replaces External Document No.

                        // Amount: use header Amount (adjust sign if your process requires)
                        Amt := Rec.Amount;

                        // Build dimension pairs from the invoice's Dimension Set ID
                        Clear(DimPairs);
                        if Rec."Dimension Set ID" <> 0 then begin
                            DimSetEntry.Reset();
                            DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
                            if DimSetEntry.FindSet() then
                                repeat
                                    DimCodeTxt := CopyStr(UpperCase(DimSetEntry."Dimension Code"), 1, 20);
                                    DimValTxt := CopyStr(DimSetEntry."Dimension Value Code", 1, 20);
                                    if DimCodeTxt <> '' then
                                        DimPairs.Add(DimCodeTxt, DimValTxt);
                                until DimSetEntry.Next() = 0;
                        end;

                        // Create the line
                        Creator.CreateVendorGJLine(
                            JournalTemplateName,     // e.g. 'GENERAL'
                            JournalBatchName,        // e.g. 'DEFAULT'
                            VendorNo,
                            PostingDt,
                            DocNo,
                            VendorInvNo,             // passed into ExternalDocumentNo parameter
                            Amt,
                            BalAccountNoDefault,     // set default below
                            DimPairs
                        );

                        Message('General Journal Line created in %1 / %2.', JournalTemplateName, JournalBatchName);
                    end;
                }
            }

            group(IncomingDocumentExt)
            {
                Caption = 'Incoming Document';

                action(ViewIncomingDocExt)
                {
                    Caption = 'View Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: View Incoming Document.');
                    end;
                }

                action(SelectIncomingDocExt)
                {
                    Caption = 'Select Incoming Document';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Select Incoming Document.');
                    end;
                }

                action(CreateIncomingDocFromFileExt)
                {
                    Caption = 'Create Incoming Document from File';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Create Incoming Document from File.');
                    end;
                }
            }
        }
    }

    var
        // 🧩 Configure these for your environment: var
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        BalAccountNoDefault: Code[20];
}