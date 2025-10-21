pageextension 50953 "Export Document Header Ext." extends "Export Document Header"
{
    layout
    {
        addlast(FSIS9060_6)
        {
            field("Additional Statement (Copy)"; Rec."Additional Statement")
            {
                ApplicationArea = All;
                Caption = 'Additional Statement (Copy)';
                Visible = false;
            }
        }
    }
}