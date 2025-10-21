tableextension 50404 "Item UOM Ext" extends "Item Unit of Measure" //5404
{
    fields
    {
        // --- Custom fields (do NOT duplicate any base fields) ---

        field(37002000; "Type"; Option)
        {
            // Adjust members/captions to your business terms if needed
            OptionMembers = Standard,Alternate,Other;
            OptionCaption = 'Standard,Alternate,Other';
            DataClassification = CustomerContent;
        }

        field(37002001; "Base Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002002; "Equivalent UOM Qty."; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002003; "Rounding Precision"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002040; "Break Charge Adjustment"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002041; "Break Chg. Adj. (Pricing Unit)"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002042; "Break Charge Method"; Option)
        {
            // Guessing common methods — change if you have defined list
            OptionMembers = None,PerUnit,PerWeight,PerVolume;
            OptionCaption = ' ,Per Unit,Per Weight,Per Volume';
            DataClassification = CustomerContent;
        }

        field(37002560; "Tare Weight"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002561; "Tare Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
        }

        field(37002700; "Label Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }

        field(37002701; "Labels per Unit"; Integer)
        {
            DataClassification = CustomerContent;
        }
    }
}