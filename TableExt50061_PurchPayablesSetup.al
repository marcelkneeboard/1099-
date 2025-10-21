tableextension 50061 "Purch & Payables Setup Ext" extends "Purchases & Payables Setup" //50061
{
    fields
    {
        // --- POBO toggles & info ---
        field(50000; "POBO Company"; Boolean)
        {
            Caption = 'Pay on Behalf Of Company';
            DataClassification = CustomerContent;
        }
        field(50001; "POBO Corporate Company Name"; Text[100])
        {
            Caption = 'Pay on Behalf Of Corporate Company Name';
            DataClassification = CustomerContent;

            // Lookup from the Company table
            TableRelation = Company.Name;
        }

        // --- POBO Purchase Journal selection ---
        field(50010; "POBO Purchase Journal Template"; Code[10])
        {
            Caption = 'Pay on Behalf Of Purchase Journal Template';
            DataClassification = SystemMetadata;
            TableRelation = "Gen. Journal Template".Name WHERE(Type = CONST(Purchases));

            trigger OnValidate()
            begin
                // Clear batch if template changes
                if xRec."POBO Purchase Journal Template" <> "POBO Purchase Journal Template" then
                    Validate("POBO Purchase Journal Batch", '');
            end;
        }
        field(50011; "POBO Purchase Journal Batch"; Code[10])
        {
            Caption = 'Pay on Behalf Of Purchase Journal Batch';
            DataClassification = SystemMetadata;
            TableRelation = "Gen. Journal Batch".Name
                WHERE("Journal Template Name" = FIELD("POBO Purchase Journal Template"));
        }

        // --- POBO Payment Journal selection ---
        field(50020; "POBO Payment Journal Template"; Code[10])
        {
            Caption = 'Pay on Behalf Of Payment Journal Template';
            DataClassification = SystemMetadata;
            TableRelation = "Gen. Journal Template".Name WHERE(Type = CONST(Payments));

            trigger OnValidate()
            begin
                if xRec."POBO Payment Journal Template" <> "POBO Payment Journal Template" then
                    Validate("POBO Payment Journal Batch", '');
            end;
        }
        field(50021; "POBO Payment Journal Batch"; Code[10])
        {
            Caption = 'Pay on Behalf Of Payment Journal Batch';
            DataClassification = SystemMetadata;
            TableRelation = "Gen. Journal Batch".Name
                WHERE("Journal Template Name" = FIELD("POBO Payment Journal Template"));
        }

        // --- POBO Due To/From Account ---
        field(50030; "POBO Due To/From G/L Account"; Code[20])
        {
            Caption = 'Pay on Behalf Of Due To/From G/L Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No." WHERE(Blocked = CONST(false));
        }
    }
}