table 50030 "EDI 2-Stageing-Purchase Order" //50030
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No"; Integer) { DataClassification = ToBeClassified; }
        field(2; "Shipment Number"; Code[50]) { DataClassification = ToBeClassified; }
        field(3; "Vendor Number"; Code[50]) { DataClassification = ToBeClassified; }
        field(4; "Carton Qty / Weight"; Code[50]) { DataClassification = ToBeClassified; }
        field(6; "Carrier's Standard Alpha Code"; Code[50]) { DataClassification = ToBeClassified; }
        field(7; "CAN"; Code[100]) { DataClassification = ToBeClassified; }
        field(8; "Bill of Lading"; Code[100]) { DataClassification = ToBeClassified; }
        field(9; "Pro Number"; Code[100]) { DataClassification = ToBeClassified; }
        field(10; "Information Contact"; Code[100]) { DataClassification = ToBeClassified; }
        field(11; "Date Shipped"; Date) { DataClassification = ToBeClassified; }
        field(12; "Time Shipped"; Time) { DataClassification = ToBeClassified; }
        field(13; "Ship to Location"; Code[100]) { DataClassification = ToBeClassified; }
        field(14; "Purchase Order"; Code[100]) { DataClassification = ToBeClassified; }
        field(15; "Ship From Location"; Code[100]) { DataClassification = ToBeClassified; }
        field(17; "N1"; Code[100]) { DataClassification = ToBeClassified; }
        field(18; "N2 Vendor Name"; Code[100]) { DataClassification = ToBeClassified; }
        field(19; "N3"; Code[100]) { DataClassification = ToBeClassified; }
        field(20; "N4"; Code[100]) { DataClassification = ToBeClassified; }
        field(21; "MAN"; Code[100]) { DataClassification = ToBeClassified; }
        field(22; "Item No SK"; Code[100]) { DataClassification = ToBeClassified; }
        field(23; "Qty"; Decimal) { DataClassification = ToBeClassified; }

        field(24; "Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Open,Closed;
            OptionCaption = ' ,Open,Closed';
        }

        field(25; "Purchase Order No.-Nav"; Code[30]) { DataClassification = ToBeClassified; }
        field(26; "Item UP (universal prod code)"; Code[30]) { DataClassification = ToBeClassified; }
        field(27; "Vendore Phone No"; Code[50]) { DataClassification = ToBeClassified; }
        field(28; "PO Date"; Date) { DataClassification = ToBeClassified; }
        field(29; "Lot No."; Code[100]) { DataClassification = ToBeClassified; }
        field(30; "Lot Expiry Date"; Date) { DataClassification = ToBeClassified; }
        field(31; "Vendor Item"; Code[30]) { DataClassification = ToBeClassified; }
        field(32; "Line Description"; Text[150]) { DataClassification = ToBeClassified; }
        field(33; "BuyFromAddress"; Text[100]) { DataClassification = ToBeClassified; }
        field(34; "Vendor Name"; Text[100]) { DataClassification = ToBeClassified; }
        field(35; "BuyFromCity"; Code[50]) { DataClassification = ToBeClassified; }
        field(36; "BuyFromState"; Code[50]) { DataClassification = ToBeClassified; }
        field(37; "BuyfromPostCode"; Code[50]) { DataClassification = ToBeClassified; }
        field(38; "ShiptoName"; Text[150]) { DataClassification = ToBeClassified; }
        field(39; "ShiptoAddr"; Text[150]) { DataClassification = ToBeClassified; }
        field(40; "Shiptocity"; Code[30]) { DataClassification = ToBeClassified; }
        field(41; "ShiptoSatte"; Code[30]) { DataClassification = ToBeClassified; }
        field(42; "ShiptoPostCode"; Code[30]) { DataClassification = ToBeClassified; }
        field(43; "Referance Item"; Code[30]) { DataClassification = ToBeClassified; }
        field(44; "No Series"; Code[30]) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}