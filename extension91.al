tableextension 50091 "User Setup Ext" extends "User Setup" //91
{
    fields
    {
        field(50000; "Batch - Special Order"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(50001; "Change Customer Blocked"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50002; "Allow Sales Order Price Change"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50003; "Allow Sales MOQ Change"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50004; "Allow Promo Date Change"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50005; "Print Pick Ticket Override"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50006; "Allow Item Unblock"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50007; "Allow Item Unblock Mgr."; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50008; "Allow Sales Order Creation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50009; "AllowCountryRecEdit"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50010; "AllowCountryCodeEdit"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50011; "Check Compliance"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50013; "Allow Delete Promos"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50014; "Allow Sales Order W/O CR"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(37002751; "Planner Type"; Option)
        {
            OptionMembers = " ",Planner,Viewer;
            OptionCaption = ' ,Planner,Viewer';
            DataClassification = ToBeClassified;
        }
    }
}