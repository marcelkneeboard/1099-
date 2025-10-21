table 50444 "Pickup Load Line" //37002066
{
    Caption = 'Pickup Load Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Pickup Load No."; Code[20])
        {
            Caption = 'Pickup Load No.';
            DataClassification = CustomerContent;
        }
        field(2; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            DataClassification = CustomerContent;
        }
        field(3; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            DataClassification = CustomerContent;
        }
        field(4; "Pickup Location Code"; Code[10])
        {
            Caption = 'Pickup Location Code';
            DataClassification = CustomerContent;
        }
        field(5; "Purchase Receipt No."; Code[20])
        {
            Caption = 'Purchase Receipt No.';
            DataClassification = CustomerContent;
        }

        // Custom fields (>= 50000)
        field(52004; "Cubic Total"; Decimal)
        {
            Caption = 'Cubic Total';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            Caption = 'Case Net Weight Total';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            Caption = 'Case Gross Weight Total';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52013; "Total Pallets"; Decimal)
        {
            Caption = 'Total Pallets';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52014; "Total Cases"; Decimal)
        {
            Caption = 'Total Cases';
            DataClassification = CustomerContent; // W01 04082018, TF01.10.01
        }
        field(52200; "Vendor Order Number"; Code[35])
        {
            Caption = 'Vendor Order Number';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52201; "Requested Receipt Date"; Date)
        {
            Caption = 'Requested Receipt Date';
            DataClassification = CustomerContent; // W01 04082018
        }
        field(52300; "Pickup Date"; Date)
        {
            Caption = 'Pickup Date';
            DataClassification = CustomerContent; // W01 04102018
        }
        field(52301; "Pickup Time"; Time)
        {
            Caption = 'Pickup Time';
            DataClassification = CustomerContent; // W01 04102018
        }
        field(52302; "Shipment Method"; Code[20])
        {
            Caption = 'Shipment Method';
            DataClassification = CustomerContent; // W01 05162018
        }
    }

    keys
    {
        // Assumes lines are unique per load by sequence number
        key(PK; "Pickup Load No.", "Sequence No.")
        {
            Clustered = true;
        }
    }
}
