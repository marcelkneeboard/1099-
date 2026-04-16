table 50132 "NAVT Count Setup"
{
    Caption = 'NAVT Count Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Variance Qty Threshold"; Decimal)
        {
            Caption = 'Variance Qty Threshold';
            DecimalPlaces = 0 : 5;
        }
        field(3; "Variance % Threshold"; Decimal)
        {
            Caption = 'Variance % Threshold';
            DecimalPlaces = 0 : 5;
        }
        field(4; "Recount Qty Threshold"; Decimal)
        {
            Caption = 'Recount Qty Threshold';
            DecimalPlaces = 0 : 5;
        }
        field(5; "Approver User ID"; Code[50])
        {
            Caption = 'Approver User ID';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(6; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template".Name;
        }
        field(7; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(8; "Min Shelf Life Days"; Integer)
        {
            Caption = 'Min Shelf Life Days';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}