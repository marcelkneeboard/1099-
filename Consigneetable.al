table 50449 "Consignee" //50000
{
    Caption = 'Consignee';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(3; Address; Text[100])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }
        field(4; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            DataClassification = CustomerContent;
            TableRelation = "Post Code";
        }
        field(5; City; Text[50])
        {
            Caption = 'City';
            DataClassification = CustomerContent;
        }
        field(6; Country; Code[10])
        {
            Caption = 'Country';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(7; "Shipment Contact Phone No."; Text[50])
        {
            Caption = 'Shipment Contact Phone No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}