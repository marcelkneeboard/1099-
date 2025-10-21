pageextension 50970 "Case Sales$ Budget Pres Ext." extends "Case Sales$ Budget President"
{
    layout
    {
        addlast(Group)
        {
            // Hidden placeholder so the extension compiles before you add real changes
            field("External Ref. (Hidden)"; Rec."External Ref.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}