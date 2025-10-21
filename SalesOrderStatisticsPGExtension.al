pageextension 50042 "SO Stats Caption Ext" extends "Sales Order Statistics" //402
{
    layout
    {
        // General group
        modify(VATAmount)
        {
            Caption = 'Tax Amount';
        }

        // Invoicing group
        modify(AmountInclVAT_Invoicing)
        {
            Caption = 'Total Amount Incl. Tax';
        }

        modify(VATAmount_Invoicing)
        {
            Caption = 'Tax Amount';
        }
    }
}






