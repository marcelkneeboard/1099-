pageextension 50971 "Customer Ordering Frqu 2 Ext." extends "Customer Ordering Frquency 2"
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