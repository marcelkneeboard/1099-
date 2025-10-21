pageextension 50015 "Apply Promo Ext" extends "Apply Promo" //50014
{
    layout
    {
        // Append our fields at the end of the existing repeater(Lines)
        addlast(Lines)
        {
            field("Promo Code"; Rec."Promo Code")
            {
                ApplicationArea = All;
                ToolTip = 'Promo code applied to the line.';
            }
            field("Promo Amount"; Rec."Promo Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Promo amount applied to the line.';
            }
            field("Promo Discount Percent"; Rec."Promo Discount Percent")
            {
                ApplicationArea = All;
                ToolTip = 'Promo discount percent applied to the line.';
            }
            field("Promo Discount Type"; Rec."Promo Discount Type")
            {
                ApplicationArea = All;
                ToolTip = 'Promo discount type applied to the line.';
            }
        }
    }
}