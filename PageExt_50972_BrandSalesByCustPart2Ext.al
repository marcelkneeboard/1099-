pageextension 50972 "Brand Sales By Cust Part2 Ext." extends "Brand Sales By Cust Part2"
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