tableextension 50115 "Sales Cr. Memo Line Ext" extends "Sales Cr.Memo Line" //115
{
    fields
    {
        // --- Custom region/sales meta ---
        field(50005; "Region Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50050; "Master Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50051; "Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50052; "Sub Category"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50053; "Sales Channel"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50054; "Format Packaging"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50070; "Promo Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

        // --- Pallet/case calcs & branding ---
        field(51003; "Calculated Layers"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(51004; "Calculated Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(51005; "Brand"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

        // --- Weights, cube, GTIN/UPC, manufacturer, customer PO ---
        field(52000; "Cubic"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52001; "Case Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52002; "Case Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52003; "Cubic By Brand"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52004; "Cubic Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52005; "Cubic Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52006; "Case Net Weight Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52007; "Case Gross Weight Line Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52008; "Case Net Weight Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52009; "Case Gross Weight Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52010; "Case Net Weight By Brand"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52011; "Case Gross Weight By Brand"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52012; "Total Pallets By Brand"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52013; "Total Pallets"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52014; "Total Cases"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52015; "Total Cases By Brand"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52016; "Line Discount Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52018; "Registration No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52019; "DUN-14 No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(52020; "Case GTIN"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52021; "Description 3"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52022; "UPC No.- Vendor Stock No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52023; "Manufacturer"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52024; "Customer PO No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(52028; "Item Production Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(52029; "Net Weight Asia"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52080; "Qty Change Reason Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(52090; "Unit Price Net"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        // --- Shipment/salesperson refs ---
        field(52130; "Shipment Method Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(52140; "Salesperson Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(52170; "Salesperson by Date"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        // --- Promo & accrual refs ---
        field(50065; "Promo Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50066; "Promo Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50067; "Promo Discount Percent"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50068; "Promo Discount Type"; Option)
        {
            // You previously set this globally as ( ,Percentage,Amount) elsewhere.
            // If you need it here too, define members and captions the same way.
            OptionMembers = Blank,Percentage,Amount;
            OptionCaption = ' ,Percentage,Amount';
            DataClassification = ToBeClassified;
        }
        field(50069; "Promo Credit No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        // --- Alt qty / original qty / pricing split ---
        field(37002000; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002001; "Writeoff"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002002; "Writeoff Responsibility"; Option)
        {
            OptionMembers = Blank,Company,Vendor;
            OptionCaption = ' ,Company,Vendor';
            DataClassification = ToBeClassified;
        }
        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002041; "Price ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(37002045; "Line Discount Type"; Option)
        {
            OptionMembers = Percent,Amount,UnitAmount;
            OptionCaption = 'Percent,Amount,Unit Amount';
            DataClassification = ToBeClassified;
        }
        field(37002046; "Line Discount Unit Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002050; "Unit Price (FOB)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002051; "Unit Price (Freight)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002052; "Line Amount (Freight)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002060; "Delivery Route No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002061; "Delivery Stop No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002093; "Total Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        // --- Promo/commission/accrual amounts ---
        field(37002120; "Promo/Rebate Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002121; "Commission Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002122; "Acc. Incl. in Price (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002123; "Acc. Excl. from Price (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002124; "Accrual Amount (Price)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002125; "Accrual Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37002126; "Accrual Order Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37002127; "Accrual Plan Type"; Option)
        {
            OptionMembers = Sales,Purchase;
            OptionCaption = 'Sales,Purchase';
            DataClassification = ToBeClassified;
        }
        field(37002128; "Accrual Source No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002129; "Accrual Source Doc. Type"; Option)
        {
            OptionMembers = None,Shipment,Receipt,Invoice,CreditMemo;
            OptionCaption = 'None,Shipment,Receipt,Invoice,Credit Memo';
            DataClassification = ToBeClassified;
        }
        field(37002130; "Accrual Source Doc. No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002131; "Accrual Source Doc. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(37002132; "Scheduled Accrual No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        // --- Contracts ---
        field(37002762; "Contract No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002763; "Outstanding Qty. (Contract)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002764; "Outstanding Qty. (Cont. Line)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
}