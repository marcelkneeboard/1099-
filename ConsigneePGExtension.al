pageextension 50010 "Consignee List Ext" extends "Consignee List" //50000
{
    layout
    {
        // Modify an existing field safely (no ApplicationArea here)
        modify("Shipment Contact Phone No.")
        {
            Caption = 'Shipment Contact Phone No.';
            ToolTip = 'Phone number to contact for shipments.';
        }
    }
}