tableextension 50373 "Order Off Invoice Allowance" extends "Order Off Invoice Allowance" //50018
{
    fields
    {
        // Do NOT re-add the field. Just modify allowed properties.
        modify("Allowace Amount")
        {
            Caption = 'Allowance Amount';
            ToolTip = 'Amount for the off-invoice allowance applied to this order.';
        }
    }
}