tableextension 50525 "Export Document Lines Ext" extends "Export Document Lines" //50015
{
    fields
    {
        // Allowed: change caption/tooltip on existing field
        modify("HACCP Category Code")
        {
            Caption = 'HACCP Category Code';
            ToolTip = 'Specifies the HACCP category.';
        }

        // Add only truly new fields (IDs and names not used anywhere)
        field(65010; "W01 Extra Note"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }
}