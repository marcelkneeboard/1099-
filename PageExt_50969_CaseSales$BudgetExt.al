pageextension 50969 "Case Sales$ Budget Ext." extends "Case Sales$ Budget"
{
    layout
    {
        addlast(Group)
        {
            // Hidden placeholder so the extension compiles even before you add real changes
            field("External Ref. (Hidden)"; Rec."External Ref.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}