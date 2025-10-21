tableextension 50338 "Pickup Load Line Ext" extends "Pickup Load Line" //50038
{
    fields
    {
        modify("Cubic Total")
        {
            ToolTip = 'Total cubic volume on the pickup load line.';
        }
        modify("Case Net Weight Total")
        {
            ToolTip = 'Total net weight of all cases on this pickup load line.';
        }
        modify("Case Gross Weight Total")
        {
            ToolTip = 'Total gross weight of all cases on this pickup load line.';
        }
        modify("Total Pallets")
        {
            ToolTip = 'Total pallets for this pickup load line.';
        }
        modify("Total Cases")
        {
            ToolTip = 'Total cases for this pickup load line.';
        }
        modify("Vendor Order Number")
        {
            ToolTip = 'Vendor-provided order number related to this pickup load.';
        }
        modify("Requested Receipt Date")
        {
            ToolTip = 'Requested receipt date at the destination.';
        }
        modify("Pickup Date")
        {
            ToolTip = 'Scheduled pickup date.';
        }
        modify("Pickup Time")
        {
            ToolTip = 'Scheduled pickup time.';
        }
        modify("Shipment Method")
        {
            ToolTip = 'Shipment method used for this pickup load line.';
        }
    }
}