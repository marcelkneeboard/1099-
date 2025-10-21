tableextension 50311 "W01 Sales & Recv. Setup Ext" extends "Sales & Receivables Setup" //311
{
    fields
    {
        // ─────────────────────────────────────────────────────────────────────
        // Non-option custom fields
        // ─────────────────────────────────────────────────────────────────────
        field(10000; "G/L Freight Account No."; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(50000; "Sales Order Legal 1"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50001; "Sales Order Legal 2"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50002; "Sales Invoice Legal 1"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50003; "Sales Invoice Legal 2"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50004; "Sales Order Legal 3"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50005; "Sales Invoice Legal 3"; Text[250])
        {
            DataClassification = CustomerContent;
        }

        field(50010; "Customer Price Override"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50012; "Use Order Date For Pricing"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50014; "CSR Manager Role"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50015; "Super User Impersonate CSR"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002050; "Del. Pricing Calc. Codeunit ID"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(37002051; "Calc. Freight on Release/Post"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002060; "Standing Order Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002061; "Copy Cmts Standing to Order"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37002062; "Delivery Trip Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002063; "Delivery Trip Unit of Weight"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002064; "Delivery Trip Unit of Volume"; Code[10])
        {
            DataClassification = CustomerContent;
        }

        field(37002190; "Deduction Management Cust. No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002191; "Deduction Management Doc. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(37002192; "Resolve Ded. With Orig. Cust."; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002660; "Recent Sales Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(37002661; "Sales Contract Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002662; "Sales Contracts Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37002671; "Sales Payment Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(37002672; "Posted Sales Payment Nos."; Code[10])
        {
            DataClassification = CustomerContent;
        }

        // ─────────────────────────────────────────────────────────────────────
        // Option fields with your requested members/captions
        // ─────────────────────────────────────────────────────────────────────

        // Minimum Order Basis ( ,,Amount,Weight,Quantity)
        field(37002000; "Minimum Order Basis"; Option)
        {
            // Leading comma creates a blank/default option
            OptionMembers = ,Amount,Weight,Quantity;
            OptionCaption = ' ,Amount,Weight,Quantity';
            DataClassification = CustomerContent;
        }

        // Default Customer Price Group (Bill-to,Sell-to)
        field(37002040; "Default Customer Price Group"; Option)
        {
            // Members must be identifiers; captions show punctuation
            OptionMembers = Bill_to,Sell_to;
            OptionCaption = 'Bill-to,Sell-to';
            DataClassification = CustomerContent;
        }

        // Delivered Pricing Calc. Method (Delivered Pricing Calc. Method)
        field(37002049; "Delivered Pricing Calc. Method"; Option)
        {
            // Provide a blank + single named value as requested
            OptionMembers = ,DeliveredPricingCalcMethod;
            OptionCaption = ' ,Delivered Pricing Calc. Method';
            DataClassification = CustomerContent;
        }

        // Terminal Market Item Level (Lot,Item/Variant/Country of Origin,Item/Variant)
        field(37002673; "Terminal Market Item Level"; Option)
        {
            OptionMembers = Lot,ItemVariantCountryOfOrigin,ItemVariant;
            OptionCaption = 'Lot,Item/Variant/Country of Origin,Item/Variant';
            DataClassification = CustomerContent;
        }
    }
}