tableextension 50003 "Payment Terms Ext" extends "Payment Terms" //3
{
    fields
    {
        field(50000; "Prevent Documents"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Prevent_Purchase_Order,Prevent_Packing_Slip,Both;
            OptionCaption = ' ,Prevent Purchase Order,Prevent Packing Slip,Both';
        }
    }
}