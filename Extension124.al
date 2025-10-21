tableextension 50124 "W01 Purch Cr Memo Hdr Ext" extends "Purch. Cr. Memo Hdr." //124
{
    fields
    {
        // --- Custom fields only (do NOT redefine any standard fields) ---

        field(50100; "Pallet Label"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pallet Label';
        }

        field(52004; "Cubic Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cubic Total';
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Case Net Weight Total';
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Case Gross Weight Total';
        }
        field(52013; "Total Pallets"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Pallets';
        }
        field(52014; "Total Cases"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Cases';
        }
        field(52015; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Name';
        }
        field(52016; "Carrier"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Carrier';
        }
        field(52017; "Add-to Pickup Load"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Add-to Pickup Load';
        }
        field(52018; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Created By';
        }
        field(52019; "Order Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Ship-to Code';
        }
        field(52020; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
        }

        field(56000; "CM Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'CM Created Date';
        }

        field(37002122; "Accrual Payment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Accrual Payment';
        }
    }
}