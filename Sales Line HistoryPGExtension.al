pageextension 50114 "Sales Line History Ext" extends "Sales Line History" //50113
{
    layout
    {
        // Optional: if your base page already shows "Amount Including VAT" and you want to rename it
        // uncomment this block; otherwise leave it out to avoid "control not found".
        /*
        modify("Amount Including VAT")
        {
            Caption = 'Amount Including Tax';
            ApplicationArea = All;
        }
        */

        // Add the tax & CSR fields that weren't on the base page yet
        addlast(Content)
        {
            group(TaxAndCSR)
            {
                Caption = 'Tax & CSR';

                field(VATPercent; Rec."VAT %")
                {
                    ApplicationArea = All;
                    Caption = 'Tax %';
                }
                field(VATCalcType; Rec."VAT Calculation Type")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Calculation Type';
                }
                field(VATBaseAmount; Rec."VAT Base Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Base Amount';
                }
                field(VATIdentifier; Rec."VAT Identifier")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Identifier';
                }
                field(VATBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Bus. Posting Group';
                }
                field(VATProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Prod. Posting Group';
                }
                field(ResponsibilityCenter; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Caption = 'CSR';
                }
            }
        }
    }
}