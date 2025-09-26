pageextension 50060 "Purch&Payables Setup Ext" extends "Purchases & Payables Setup"
{
    layout
    {
        // Your existing caption change
        modify("Allow VAT Difference")
        {
            Caption = 'Allow Tax Difference';
        }

        // Create a separate POBO FastTab (like Number Series)
        addafter("Number Series")
        // If your build can't find "Number Series", replace the line above with:
        // addlast(Content)
        {
            group(POBOFastTab)
            {
                Caption = 'POBO';
                ShowCaption = true; // makes it a FastTab

                field(POBOCompany; Rec."POBO Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mark if this company uses POBO (Pay On Behalf Of) processing.';
                }
                field(POBOCorporateCompanyName; Rec."POBO Corporate Company Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Corporate entity name used for POBO processing (from Company list).';
                }

                field(POBOPurchJnlTemplate; Rec."POBO Purchase Journal Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'General Journal Template (Type = Purchases) used for POBO postings.';
                }
                field(POBOPurchJnlBatch; Rec."POBO Purchase Journal Batch")
                {
                    ApplicationArea = All;
                    ToolTip = 'General Journal Batch tied to the POBO Purchase Journal Template.';
                }

                field(POBOPayJnlTemplate; Rec."POBO Payment Journal Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'General Journal Template (Type = Payments) used for POBO payments.';
                }
                field(POBOPayJnlBatch; Rec."POBO Payment Journal Batch")
                {
                    ApplicationArea = All;
                    ToolTip = 'General Journal Batch tied to the POBO Payment Journal Template.';
                }

                field(POBODueToFromGL; Rec."POBO Due To/From G/L Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Default G/L account used for POBO due to/from entries.';
                }
            }
        }
    }
}