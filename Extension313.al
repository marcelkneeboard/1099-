tableextension 50313 "Inventory Setup Ext" extends "Inventory Setup" //313
{
    fields
    {
        // ---- Custom fields (do NOT duplicate base fields) ----

        field(50000; "Template – Special Order"; Code[10])
        {
            DataClassification = CustomerContent; // TRF0008
        }

        field(50001; "Item Picture Path"; Text[250])
        {
            DataClassification = CustomerContent; // W01 110620
        }

        field(50002; "Picture File Extension"; Option)
        {
            OptionMembers = " ",JPG,PNG,GIF,BMP,TIFF,WEBP;
            OptionCaption = ' ,JPG,PNG,GIF,BMP,TIFF,WEBP';
            DataClassification = CustomerContent; // W01 110620
        }

        field(37002000; "Measuring System"; Option)
        {
            OptionMembers = " ",Imperial,Metric;
            OptionCaption = ' ,Imperial,Metric';
            DataClassification = CustomerContent; // PR1.00
        }

        field(37002001; "Near-Zero Qty. Value"; Decimal)
        {
            DataClassification = CustomerContent; // P8000548A
        }

        field(37002010; "Adjust Cost - Post to G/L"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002011; "Adjust Cost - Lock Time (s)"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002012; "Adjust Cost - Unlock Time (ms)"; Integer)
        {
            DataClassification = CustomerContent;
        }

        field(37002020; "Lot Pref. Enforcement Level"; Option)
        {
            OptionMembers = " ",None,Warning,Blocked;
            OptionCaption = ' ,None,Warning,Blocked';
            DataClassification = CustomerContent;
        }

        field(37002021; "Shortcut Lot Spec. 1 Code"; Code[10]) { DataClassification = CustomerContent; }
        field(37002022; "Shortcut Lot Spec. 2 Code"; Code[10]) { DataClassification = CustomerContent; }
        field(37002023; "Shortcut Lot Spec. 3 Code"; Code[10]) { DataClassification = CustomerContent; }
        field(37002024; "Shortcut Lot Spec. 4 Code"; Code[10]) { DataClassification = CustomerContent; }
        field(37002025; "Shortcut Lot Spec. 5 Code"; Code[10]) { DataClassification = CustomerContent; }

        field(37002030; "Chg. Lot Status Document Nos."; Code[10])
        {
            DataClassification = CustomerContent; // PR3.60
        }

        field(37002031; "Quarantine Lot Status"; Code[10]) { DataClassification = CustomerContent; }
        field(37002032; "Quality Control Lot Status"; Code[10]) { DataClassification = CustomerContent; }
        field(37002033; "Sales Lot Status"; Code[10]) { DataClassification = CustomerContent; }
        field(37002034; "Purchase Lot Status"; Code[10]) { DataClassification = CustomerContent; }
        field(37002035; "Output Lot Status"; Code[10]) { DataClassification = CustomerContent; }
        field(37002036; "Quality Ctrl. Fail Lot Status"; Code[10]) { DataClassification = CustomerContent; }

        field(37002040; "Def. Price Rounding Method"; Code[10])
        {
            DataClassification = CustomerContent; // PR3.60
        }

        field(37002041; "Price Selection Priority"; Option)
        {
            // Adjust to your exact model if needed
            OptionMembers = " ",LowestPrice,HighestPriority,MostSpecific;
            OptionCaption = ' ,Lowest Price,Highest Priority,Most Specific';
            DataClassification = CustomerContent; // PR3.60
        }

        field(37002080; "Sale Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002081; "Purch. Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002082; "Pos. Adj. Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002083; "Neg. Adj. Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002084; "Phys. Count Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002085; "Transfer Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002086; "Consumption Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }
        field(37002087; "Output Alt. Qty. Default"; Option)
        {
            OptionMembers = " ",None,ItemUOM,AltUOM;
            OptionCaption = ' ,None,Item UOM,Alt. UOM';
            DataClassification = CustomerContent; // PR3.60
        }

        field(37002088; "Default Alt. Qty. Tolerance %"; Decimal)
        {
            DataClassification = CustomerContent; // PR3.60
        }

        field(37002090; "Blank Captions (Non Alt. Qty.)"; Boolean)
        {
            DataClassification = CustomerContent; // PR3.61
        }

        field(37002091; "Lot Trace Summary Level"; Option)
        {
            // Matches your wording: (Lot, Item/Variant/Country of Origin, Item/Variant)
            OptionMembers = Lot,"ItemVariantCountryOfOrigin","ItemVariant";
            OptionCaption = 'Lot,Item/Variant/Country of Origin,Item/Variant';
            DataClassification = CustomerContent;
        }

        field(37002210; "Repack Order Nos."; Code[10]) { DataClassification = CustomerContent; }
        field(37002211; "Default Repack Location"; Code[10]) { DataClassification = CustomerContent; }

        field(37002460; "Unapproved Item Nos."; Code[10])
        {
            DataClassification = CustomerContent; // PR1.00
        }

        field(37002461; "ABC Detail Posting"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002540; "Add Q/C Tests for Phys. Count"; Boolean)
        {
            DataClassification = CustomerContent; // PR1.10.04
        }

        field(37002541; "All Q/C Tests Must Be Done"; Boolean)
        {
            DataClassification = CustomerContent; // PR1.10
        }

        field(37002560; "Container IDs"; Code[10]) { DataClassification = CustomerContent; } // PR3.61
        field(37002561; "Offsite Cont. Location Code"; Code[10]) { DataClassification = CustomerContent; } // PR3.61
        field(37002562; "Container Usage Doc. Nos."; Code[10]) { DataClassification = CustomerContent; } // PR3.70.07

        field(37002680; "Commodity Cost by Location"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002681; "Comm. Cost Rounding Precision"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(37002682; "Cost Adjust on Comm. Post"; Boolean)
        {
            DataClassification = CustomerContent;
        }

        field(37002683; "Commodity UOM Type"; Option)
        {
            OptionMembers = " ",Weight,Volume,Count;
            OptionCaption = ' ,Weight,Volume,Count';
            DataClassification = CustomerContent;
        }

        field(37002685; "Commodity Manifest Nos."; Code[10]) { DataClassification = CustomerContent; }
        field(37002686; "Posted Comm. Manifest Nos."; Code[10]) { DataClassification = CustomerContent; }
        field(37002687; "Comm. Rcpt. Lot Nos."; Code[10]) { DataClassification = CustomerContent; }
    }
}