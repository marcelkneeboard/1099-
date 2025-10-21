tableextension 50122 "PurchInvHeader Ext" extends "Purch. Inv. Header" //122
{
    fields
    {
        field(50000; "Pickup Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(50001; "Pickup Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(50100; "Pallet Label"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(51200; "EDI Order"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(52004; "Cubic Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52013; "Total Pallets"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52014; "Total Cases"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(52015; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(52016; "Carrier"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(52017; "Add-to Pickup Load"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(52018; "Created By"; Code[100])
        {
            DataClassification = SystemMetadata;
        }
        field(52019; "Order Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(52020; "Created Date"; Date)
        {
            DataClassification = SystemMetadata;
        }
        field(56000; "Invoice Created Date"; Date)
        {
            DataClassification = SystemMetadata;
        }

        field(37002122; "Accrual Payment"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002686; "Commodity Manifest Order"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37002688; "Comm. P.O. Manifest No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002689; "Comm. P.O. Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(37002690; "Comm. P.O. End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(37002691; "Commodity Item No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002695; "Commodity P.O. Type"; Option)
        {
            // Use explicit 'Blank' member; show as empty string to users
            OptionMembers = Blank,Producer,Hauler,Broker;
            OptionCaption = ' ,Producer,Hauler,Broker';
            DataClassification = CustomerContent;
        }
        field(37002696; "Blended Comm. Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }
}