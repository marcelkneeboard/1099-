tableextension 50766 "Purchase Header Ext" extends "Purchase Header" //38
{
    fields
    {
        // Promo Discount Type
        field(50150; "Promo Discount Type"; Option)
        {
            OptionMembers = " ",Percentage,Amount;
            DataClassification = ToBeClassified;
        }

        // Manufacturer Plant
        field(50151; "Manufacturer Plant"; Option)
        {
            OptionMembers = " ",POG1,POG3a,POG3b,POG4abc,POG5;
            DataClassification = ToBeClassified;
        }

        // Writeoff Responsibility
        field(50152; "Writeoff Responsibility"; Option)
        {
            OptionMembers = " ",Company,Vendor;
            DataClassification = ToBeClassified;
        }

        // Freshness Calc. Method
        field(50153; "Freshness Calc. Method"; Option)
        {
            OptionMembers = " ","Days To Fresh","Best If Used By","Sell By";
            DataClassification = ToBeClassified;
        }

        // Line Discount Type
        field(50154; "Line Discount Type"; Option)
        {
            OptionMembers = Percent,Amount,"Unit Amount";
            DataClassification = ToBeClassified;
        }

        // Accrual Plan Type
        field(50155; "Accrual Plan Type"; Option)
        {
            OptionMembers = Sales,Purchase;
            DataClassification = ToBeClassified;
        }

        // Accrual Source Doc. Type
        field(50156; "Accrual Source Doc. Type"; Option)
        {
            OptionMembers = None,Shipment,Receipt,Invoice,"Credit Memo";
            DataClassification = ToBeClassified;
        }

        // Customer Weight Code
        field(50157; "Customer Weight Code"; Option)
        {
            OptionMembers = LBS,KG;
            DataClassification = ToBeClassified;
        }

        // Certification (Meat)
        field(50158; "Certification (Meat)"; Option)
        {
            OptionMembers = " ",Meat,Poultry,"Meat and Poultry","Siluriformes Fish","None of the Above";
            DataClassification = ToBeClassified;
        }

        // Container Size
        field(50159; "Container Size"; Option)
        {
            OptionMembers = " ","20","40";
            DataClassification = ToBeClassified;
        }

        // Temperature Control
        field(50160; "Temperature Control"; Option)
        {
            OptionMembers = " ","34","0",Dry;
            DataClassification = ToBeClassified;
        }
    }
}