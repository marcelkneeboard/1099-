pageextension 50161 "Inventory Setup Ext" extends "Inventory Setup" //461
{
    layout
    {
        modify("Automatic Cost Posting")
        {
            Caption = 'Auto Cost Posting';
        }

        modify("Expected Cost Posting to G/L")
        {
            Caption = 'Post Expected Costs to G/L';
        }

        modify("Location Mandatory")
        {
            Caption = 'Require Location on Entries';
        }
    }
}