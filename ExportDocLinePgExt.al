pageextension 50955 "Export Document Lines Ext." extends "Export Document Lines"
{
    layout
    {
        addlast(Content)
        {
            // placeholder so the extension isn't empty
            field("Note (Copy)"; Rec.Description)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}