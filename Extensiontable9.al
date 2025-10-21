tableextension 50009 "CountryRegion Ext" extends "Country/Region" //9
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