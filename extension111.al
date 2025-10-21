tableextension 50111 "Sales Shipment Line Ext" extends "Sales Shipment Line" //111
{
    fields
    {
        field(50000; "Date/Time Created"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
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
        field(50056; "Production Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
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
            OptionMembers = " ","Percentage","Amount";
            DataClassification = ToBeClassified;
        }
        field(51000; "Case Count/Pack"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(51001; "Cases Per Layer"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(51002; "Cases Per Pallet"; Integer)
        {
            DataClassification = ToBeClassified;
        }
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
        field(52025; "Special Order"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52026; "Special Order Purchase No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(52027; "Special Order Purch. Line No."; Integer)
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
        field(52030; "Number of Units"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52040; "Net Weight Override"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52041; "Net Weight Manual"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52042; "Gross Weight Manual"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52045; "Case Qty Random Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(52050; "Customer Guar. Shelf Life"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(52060; "Expiration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(52070; "Harmonized Code"; Text[50])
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
        field(52130; "Shipment Method Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(52140; "Salesperson Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(52150; "External Document No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(52170; "Salesperson by Date"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(58000; "Lot No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(37002000; "Original Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002015; "Supply Chain Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(37002040; "Invoice at Shipped Price"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(37002041; "Price ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(37002042; "Off-Invoice Allowance Code"; Code[10])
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
        field(37002067; "Delivery Trip No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(37002081; "Quantity (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002085; "Qty. Invoiced (Alt.)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002093; "Total Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002124; "Accrual Amount (Price)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(37002660; "Comment"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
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







