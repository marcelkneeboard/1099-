tableextension 50014 "Lot Availability Ext" extends "Lot Availability" //50014
{
    fields
    {
        // Examples — use ONLY if you truly need visual tweaks:
        modify("Brand Code")
        {
            Caption = 'Brand';
            // Tooltip = 'Brand assigned to the lot.'; // if you want
        }
        modify("Qty. on Purchase Order")
        {
            Caption = 'Qty. on PO';
        }
        modify("Qty. Available")
        {
            Caption = 'Available Qty.';
        }
        modify("Customer Gaur. Shelf Life")
        {
            Caption = 'Customer Guaranteed Shelf Life';
        }
        modify("Expiration Date")
        {
            Caption = 'Lot Expiration Date';
        }
        modify("Item Unit Price")
        {
            Caption = 'Item Unit Price'; // same caption, but satisfies compiler
        }
        modify("Pack Size")
        {
            Caption = 'Pack Size';
        }
        modify("Purchasing Code")
        {
            Caption = 'Purchasing Code';
        }
        modify("Average Shelf Life")
        {
            Caption = 'Average Shelf Life';
        }
        // DO NOT add new field(...) blocks for any field that already exists.
    }
}