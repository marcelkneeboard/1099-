pageextension 50974 "Sales Line Drilldown Ext." extends "Sales Line Drilldown"
{
    layout
    {
        addlast(Group)
        {
            // Hidden placeholder so the extension compiles; replace with real customizations later
            field("Amount (Hidden Copy)"; Rec.Amount)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}