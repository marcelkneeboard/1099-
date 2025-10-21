pageextension 50975 "Sales Shipment TotMonth Ext." extends "Sales Shipment Totals / Month"
{
    layout
    {
        addlast(Group)
        {
            // Invisible placeholder so the extension compiles without referencing Rec
            label(ExtPlaceholder)
            {
                ApplicationArea = All;
                Caption = '';
                Visible = false;
            }
        }
    }
}