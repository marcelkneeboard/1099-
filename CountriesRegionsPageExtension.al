pageextension 50941 "Countries/Regions Ext.Check" extends "Countries/Regions" //10
{
    layout
    {
        // Add the field into the main repeater after the Name column
        addafter(Name)
        {
            field("Check Compliance"; Rec."Check Compliance")
            {
                ApplicationArea = All;
                ToolTip = 'Require active Country Registration and customer registration for this country.';
                Editable = true;
            }
        }
    }
}