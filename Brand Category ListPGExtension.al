pageextension 50011 "Brand Category List Ext" extends 50001 //50001
{
    // If your base object is named (not ID), use: extends "Brand Category List"

    layout
    {
        // Modify existing fields (do NOT re-add them)
        modify(Code)
        {
            Caption = 'Brand Category Code';
            ToolTip = 'Unique code for the brand category.';
        }


    }

    actions
    {
        // Add a simple action; safe to set ApplicationArea here
        addlast(Processing)
        {
            action(OpenBrandItems)
            {
                ApplicationArea = All;
                Caption = 'Items in Category';
                Image = Item;
                RunObject = page "Item List";
                // If you later have a field that links items to this category,
                // you can add RunPageLink to filter the Item List.
            }
        }
    }
}