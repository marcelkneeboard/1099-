tableextension 50050 "Contact Ext" extends Contact //5050
{
    fields
    {
        // New long email field (use this instead of trying to resize base "E-Mail")
        field(50500; "E-Mail (Ext)"; Text[250])
        {
            DataClassification = CustomerContent;
        }

        // New second email field
        field(50501; "E-Mail 2 (Ext)"; Text[250])
        {
            DataClassification = CustomerContent;
        }

        // New long search email (code) field
        field(50502; "Search E-Mail (Ext)"; Code[250])
        {
            DataClassification = CustomerContent;
        }
    }
}