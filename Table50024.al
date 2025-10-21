table 50024 "Export Document Header Enabled" //50024
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Application Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Original,Lost_Certificate,Incorrect_Certificate,Importer_Exporter_Changed,Certificate_Missing_Required_Information,Importing_Country_Border_Closure,Split_Shipment,Consolidated_Shipment;
            OptionCaption = 'Original,Lost Certificate,Incorrect Certificate,Importer/Exporter Changed,Certificate Missing Required Information,Importing Country Border Closure,Split Shipment,Consolidated Shipment';
        }
        field(3; "Certificate No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Shipment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Commercial_Sale,Personal_Consumption,Ships_Store,Airline,US_Military,Samples,US_Embassy;
            OptionCaption = 'Commercial Sale,Personal Consumption,Ship''s Store,Airline,U.S. Military,Samples,U.S. Embassy';
        }
        field(5; "Date of Request"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Country of Destination"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Country of Final Destination"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Export Est. No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Export Mark"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = USDA_Export_Mark,Unique_Identifier;
            OptionCaption = 'USDA Export Mark,Unique Identifier';
        }
        field(10; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,FSIS_9060_6;
            OptionCaption = ',FSIS 9060-6';
        }
        field(11; "Applicant Printed Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Official Printed Name-Title"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Additional Statement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Sell-to Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Document No.")
        {
            Clustered = true;
        }
    }
}