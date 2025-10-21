tableextension 50767 "Warehouse Activity Line Ext" extends "Warehouse Activity Line" //5767
{
    fields
    {
        // ──────────────── Container-related custom fields ────────────────
        field(11028580; "Qty. in Container"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11028581; "Qty. to Container"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11028582; "Include In Container"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        // ──────────────── Alt. quantity tracking (PR4.00.02) ─────────────
        field(37002080; "Alt. Qty. Transaction No."; Integer)
        {
            DataClassification = CustomerContent; // PR4.00.02
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR4.00.02
        }
        field(37002082; "Qty. to Handle (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR4.00.02
        }
        field(37002083; "Quantity Handled (Alt.)"; Decimal)
        {
            DataClassification = CustomerContent; // PR4.00.02
        }

        // ──────────────── ADC Activity (Option) ────────────────
        field(37002400; "ADC Activity"; Option)
        {
            OptionMembers = None,Pick;
            OptionCaption = 'None,Pick';
            DataClassification = CustomerContent;
        }

        // ──────────────── Container linkage ────────────────
        field(37002560; "Container Qty."; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(37002561; "Container ID"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002562; "First Container Line No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(37002563; "Related Container Line No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(37002564; "Container License Plate"; Code[50])
        {
            DataClassification = CustomerContent;
        }

        // ──────────────── Staged pick linkage ────────────────
        field(37002760; "From Staged Pick No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002761; "From Staged Pick Line No."; Integer)
        {
            DataClassification = CustomerContent;
        }
    }
}








