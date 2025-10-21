pageextension 50787 "Vendor List Ext" extends "Vendor List" //27
{
    layout
    {
        // Caption tweaks that won't collide with existing controls
        modify("Post Code")
        {
            Caption = 'ZIP Code';
            ApplicationArea = All;
        }

        modify("VAT Bus. Posting Group")
        {
            Caption = 'Tax Bus. Posting Group';
            ApplicationArea = All;
        }
    }

    // NOTE: The actions you pasted are already on the base page.
    // Adding them again would create duplicates and fail compilation.
    // If you need NEW custom actions, tell me their purpose and I’ll
    // add them under a unique group without conflicting with base actions.
}