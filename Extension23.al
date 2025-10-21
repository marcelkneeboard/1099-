tableextension 50023 "Vendor Ext" extends Vendor //23
{
    fields
    {
        field(50000; "E-Mail 2"; Text[250])
        {
            DataClassification = ToBeClassified;
        }

        field(50300; "EDI Vendor"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50301; "EDI Vendor ID"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50302; "EDI Export Doc. Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50303; "Export Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50304; "EDI Import Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50305; "FTP Site"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50306; "FTP User Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50307; "FTP Password"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50308; "Upload Path"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50309; "Download Path"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50310; "EDI Send GTIN"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50315; "EDI Send EDI ID"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50316; "EDI ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50317; "EDI Qualifier"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50318; "EDI Group ID"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

        field(50319; "EDI Version"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,TF1_00N,TF1_01Y;
            OptionCaption = ' ,TF1.00N,TF1.01Y';
        }

        // Updated per your spec: two leading blanks (kept as Blank & Blank2)
        field(37002000; "Minimum Order Basis"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Blank2,Amount,Weight,Quantity;
            OptionCaption = ',,Amount,Weight,Quantity';
        }
        field(37002001; "Minimum Order Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002002; "Minimum Order Unit of Measure"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002060; "Default Delivery Route No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002685; "Comm. Rcpt. Lot Nos."; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(37002686; "Commodity Vendor Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Producer,Hauler,Broker;
            OptionCaption = ' ,Producer,Hauler,Broker';
        }

        field(37002687; "Commodity Invoicing Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Manual,Manifest,Monthly;
            OptionCaption = 'Manual,Manifest,Monthly';
        }

        field(37002688; "Producer Zone Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(37002689; "Comm. Adv. Payment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Blank,Fixed_Amount,Calculated;
            OptionCaption = ' ,Fixed Amount,Calculated';
        }

        field(37002690; "Comm. Adv. Payment Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(37002800; "Total Maintenance Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
}








