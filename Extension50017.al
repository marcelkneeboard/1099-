tableextension 50343 "Off Invoice Allowance Line Ext" extends "Off Invoice Allowance Line" //50017
{
    fields
    {
        // This is YOUR new field, only in your extension
        field(50001; "Brand Filter (Ext)"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Filter';
            ToolTip = 'Brand filter defined by extension.';
        }
    }
}