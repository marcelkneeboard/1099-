tableextension 50009 "CountryRegion Ext" extends "Country/Region"
{
    fields
    {
        field(50000; "Registration Required"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "Check Compliance"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
    }
}