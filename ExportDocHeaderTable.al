table 50052 "Export Document Header"
{
    Caption = 'Export Document Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20]) { Caption = 'Document No.'; DataClassification = CustomerContent; }
        field(2; "Sell-to Customer No."; Code[20]) { Caption = 'Sell-to Customer No.'; DataClassification = CustomerContent; TableRelation = Customer."No."; }
        field(3; "Sell-to Customer Name"; Text[100]) { Caption = 'Sell-to Customer Name'; DataClassification = CustomerContent; }
        field(4; "Date of Request"; Date) { Caption = 'Date of Request'; DataClassification = CustomerContent; }
        field(5; "Country of Destination"; Code[10]) { Caption = 'Country of Destination'; DataClassification = CustomerContent; TableRelation = "Country/Region".Code; }
        field(6; "Country of Final Destination"; Code[10]) { Caption = 'Country of Final Destination'; DataClassification = CustomerContent; TableRelation = "Country/Region".Code; }
        field(7; "Applicant Printed Name"; Text[100]) { Caption = 'Applicant Printed Name'; DataClassification = CustomerContent; }
        field(8; "Official Printed Name-Title"; Text[100]) { Caption = 'Official Printed Name-Title'; DataClassification = CustomerContent; }
        field(9; "Application Type"; Text[50]) { Caption = 'Application Type'; DataClassification = CustomerContent; }
        field(10; "Certificate No."; Code[30]) { Caption = 'Certificate No.'; DataClassification = CustomerContent; }
        field(11; "Shipment Type"; Text[50]) { Caption = 'Shipment Type'; DataClassification = CustomerContent; }
        field(12; "Export Est. No."; Code[20]) { Caption = 'Export Est. No.'; DataClassification = CustomerContent; }
        field(13; "Export Mark"; Text[50]) { Caption = 'Export Mark'; DataClassification = CustomerContent; }
        field(14; "Additional Statement"; Text[2048]) { Caption = 'Additional Statement'; DataClassification = CustomerContent; }
    }

    keys { key(PK; "Document No.") { Clustered = true; } }

    fieldgroups
    {
        fieldgroup(DropDown; "Document No.", "Sell-to Customer No.", "Sell-to Customer Name", "Date of Request") { }
    }
}