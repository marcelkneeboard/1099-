tableextension 50010 "ShipmentMethod Ext" extends "Shipment Method" //10
{
    fields
    {
        field(50000; "Pickup Method"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "Req. Receipt Date Mandatory"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50002; "Pickup Date Mandatory"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}