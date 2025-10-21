tableextension 50064 "Pickup Location Ext" extends "Pickup Location" //50019
{
    fields
    {
        modify("Pickup Location Default")
        {
            Caption = 'Pickup Location Default';
            ToolTip = 'Marks this pickup location as the default for the vendor.';
        }
    }
}