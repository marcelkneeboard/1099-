codeunit 50990 "Sales Line No. Validate Ext"
{
    Subtype = Normal;
    SingleInstance = false;

    // This subscriber runs AFTER Microsoft’s own "No." OnValidate has finished.
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', true, true)]
    local procedure SalesLineNoOnAfterValidate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        // Standard records
        SalesHeader: Record "Sales Header";
        StdTxt: Record "Standard Text";
        GLAcc: Record "G/L Account";
        Item: Record Item;
        Res: Record Resource;
        FA: Record "Fixed Asset";
        ItemCharge: Record "Item Charge";
        CountryRegionRec: Record "Country/Region"; // Table 9

        // Your custom records/tables (keep names as used in your C/AL; they must exist in your app/db)
        CountryRegistration: Record "Country Registration";
        CountryRegDetail: Record "Country Registration Detail";
        BrandFactbox: Record "Sales Line Brand Factbox"; // adjust to your real table name if different
        BrandItem: Record "Brand Item Part";                      // adjust to your real table name if different
        CustSpecShelfLife: Record "Item Sales MOQ";

        // Your custom codeunits/managers (declare as needed if you call them below)
        ItemSalesPriceMgmt: Codeunit "Item Sales Price Mgmt.";
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        CalendarMgmt: Codeunit "Calendar Management";
    // CalChange is referenced in your snippet; if it’s a codeunit/enum you own, add it here.
    // AccrualMgmt, ProcessFns, etc. are omitted on purpose (base already did its work before this event).
    begin
        // Safety checks
        if Rec."No." = '' then
            exit;

        // Get Sales Header for context
        if not SalesHeader.Get(Rec."Document Type", Rec."Document No.") then
            exit;

        // === BEGIN: Your custom additions originally inside the trigger ===

        case Rec.Type of
            Rec.Type::" ":
                begin
                    // Standard Text behavior (kept, harmless and often useful in OnAfterValidate as well)
                    if StdTxt.Get(Rec."No.") then begin
                        Rec.Description := StdTxt.Description;
                        Rec."Allow Item Charge Assignment" := false;
                    end;
                end;

            Rec.Type::"G/L Account":
                begin
                    // Copy of harmless descriptive setup; base already validated posting flags earlier
                    if GLAcc.Get(Rec."No.") then begin
                        Rec.Description := GLAcc.Name;
                        Rec."Gen. Prod. Posting Group" := GLAcc."Gen. Prod. Posting Group";
                        Rec."VAT Prod. Posting Group" := GLAcc."VAT Prod. Posting Group";
                        Rec."Tax Group Code" := GLAcc."Tax Group Code";
                        Rec."Allow Invoice Disc." := false;
                        Rec."Allow Item Charge Assignment" := false;
                    end;
                end;

            // Note: Base has already done the heavy “Item” logic; here we add your custom enrichments.
            Rec.Type::Item:
                begin
                    if Item.Get(Rec."No.") then begin
                        // W01 – language & translations (if you rely on it)
                        if SalesHeader."Language Code" <> '' then
                            ; // add your translation call if you expose it via your own codeunit

                        // W01: copy “Description US” and harmonized code from your Country Registration table
                        Rec.Validate("Description US", Item.Description);
                        CountryRegistration.SetRange("Item No.", Rec."No.");
                        CountryRegistration.SetRange("Country Code", SalesHeader."Sell-to Country/Region Code");
                        if CountryRegistration.FindFirst() then
                            Rec.Validate("Harmonized Code", CountryRegistration."Harmonized Code");

                        // Validate Purchasing Code from Item (if present in your schema)
                        Rec.Validate("Purchasing Code", Item."Purchasing Code");

                        // AMS fields (your custom fields)
                        Rec.Validate("AMS Certificate", Item."AMS Certificate");
                        if SalesHeader."Sell-to Country/Region Code" <> 'CR' then
                            Rec.Validate("AMS Plant No.", Item."AMS Plant Number")
                        else
                            Rec.Validate("AMS Plant No.", Item."Costa Rica Plant Number");
                        Rec.Validate("AMS Commodity", Rec."Item Category Code");

                        // Customer-specific shelf life fallback
                        CustSpecShelfLife.SetRange("Sales Type", CustSpecShelfLife."Sales Type"::Customer);
                        CustSpecShelfLife.SetRange("Sales Code", Rec."Sell-to Customer No.");
                        CustSpecShelfLife.SetRange(Type, CustSpecShelfLife.Type::Item);
                        CustSpecShelfLife.SetRange(Code, Rec."No.");
                        if CustSpecShelfLife.FindFirst() then
                            Rec.Validate("Cust. Spec. Guar. Shelf Life", CustSpecShelfLife."Customer Guar. Shelf Life")
                        else
                            Rec.Validate("Cust. Spec. Guar. Shelf Life", Item."Customer Guar. Shelf Life");

                        // Label UOM for Return Order documents (if those fields exist in your schema)
                        if Rec."Document Type" = Rec."Document Type"::"Return Order" then
                            Rec.Validate("Label Unit of Measure Code", Item."Label Unit of Measure");
                    end;

                    // === Compliance logic ===
                    // Enforce sell-to country compliance unless Sales Header allows bypass
                    CountryRegionRec.Reset();
                    CountryRegionRec.SetRange(Code, SalesHeader."Sell-to Country/Region Code");
                    if CountryRegionRec.FindFirst() and (not SalesHeader."Allow Entering Items W/O CR") then begin
                        if CountryRegionRec."Check Compliance" then begin
                            // Must exist for item/country
                            CountryRegDetail.Reset();
                            CountryRegDetail.SetRange("No.", Rec."No.");
                            CountryRegDetail.SetRange("Country Code", SalesHeader."Sell-to Country/Region Code");
                            if not CountryRegDetail.FindFirst() then
                                Error('Item %1 is not registered for sale in country %2.',
                                      Rec."No.", SalesHeader."Sell-to Country/Region Code");

                            // Find an active Country Registration via detail’s Record ID
                            CountryRegDetail.Reset();
                            CountryRegDetail.SetRange("No.", Rec."No.");
                            CountryRegDetail.SetRange("Country Code", SalesHeader."Sell-to Country/Region Code");
                            if CountryRegDetail.FindSet() then begin
                                repeat
                                    CountryRegistration.Get(CountryRegDetail."Record ID");
                                until (CountryRegDetail.Next() = 0) or (CountryRegistration.Active);
                            end;

                            if not CountryRegistration.Active then
                                Error('There is no active Country Registration for this Item');

                            // Customer must also be registered under that active Registration
                            CountryRegDetail.Reset();
                            CountryRegDetail.SetRange("Record ID", CountryRegistration."Record ID");
                            CountryRegDetail.SetRange("No.", SalesHeader."Sell-to Customer No.");
                            if not CountryRegDetail.FindFirst() then
                                Error('Customer %1 is not registered for sale in country %2.',
                                      SalesHeader."Sell-to Customer No.", SalesHeader."Sell-to Country/Region Code");

                            // Expiration checks
                            if CountryRegistration."Registration Expiration" < Today then
                                Error('Item %1 is expired for sale in country %2.',
                                      Rec."No.", SalesHeader."Sell-to Country/Region Code");

                            if SalesHeader."Shipment Date" <> 0D then
                                if CountryRegistration."Registration Expiration" < CalcDate('+60D', SalesHeader."Shipment Date") then
                                    Error('Item %1 is about to expire for sale in country %2.',
                                          Rec."No.", SalesHeader."Sell-to Country/Region Code");
                        end;
                    end;

                    // Brand → FactBox row (your custom table)
                    if Rec.Brand <> '' then begin
                        BrandFactbox.Reset();
                        BrandFactbox.SetRange("Document No.", Rec."Document No.");
                        BrandFactbox.SetRange("Document Type", Rec."Document Type");
                        BrandFactbox.SetRange(Brand, Rec.Brand);
                        if not BrandFactbox.FindFirst() then begin
                            BrandFactbox.Init();
                            BrandFactbox.Validate("Document No.", Rec."Document No.");
                            BrandFactbox.Validate("Document Type", Rec."Document Type");
                            BrandFactbox.Validate(Brand, Rec.Brand);
                            BrandFactbox.Insert(true);
                        end;
                    end;

                    // BrandItem link
                    if Rec.Brand <> '' then begin
                        if not BrandItem.Get(Rec."Sell-to Customer No.", Rec."No.") then begin
                            BrandItem.Init();
                            BrandItem.Validate("Customer No.", Rec."Sell-to Customer No.");
                            BrandItem.Validate("Item No.", Rec."No.");
                            BrandItem.Insert(true);
                        end;
                    end;
                end;

            Rec.Type::Resource:
                begin
                    if Res.Get(Rec."No.") then begin
                        Rec.Description := Res.Name;
                        Rec."Description 2" := Res."Name 2";
                        Rec."Unit of Measure Code" := Res."Base Unit of Measure";
                        Rec."Unit Cost (LCY)" := Res."Unit Cost";
                        Rec."Gen. Prod. Posting Group" := Res."Gen. Prod. Posting Group";
                        Rec."VAT Prod. Posting Group" := Res."VAT Prod. Posting Group";
                        Rec."Tax Group Code" := Res."Tax Group Code";
                        Rec."Allow Item Charge Assignment" := false;
                    end;
                end;

            Rec.Type::"Fixed Asset":
                begin
                    if FA.Get(Rec."No.") then begin
                        Rec.Description := FA.Description;
                        Rec."Description 2" := FA."Description 2";
                        Rec."Allow Invoice Disc." := false;
                        Rec."Allow Item Charge Assignment" := false;
                    end;
                end;

            Rec.Type::"Charge (Item)":
                begin
                    if ItemCharge.Get(Rec."No.") then begin
                        Rec.Description := ItemCharge.Description;
                        Rec."Gen. Prod. Posting Group" := ItemCharge."Gen. Prod. Posting Group";
                        Rec."VAT Prod. Posting Group" := ItemCharge."VAT Prod. Posting Group";
                        Rec."Tax Group Code" := ItemCharge."Tax Group Code";
                        Rec."Allow Invoice Disc." := false;
                        Rec."Allow Item Charge Assignment" := false;
                    end;
                end;
        end;

        // === END: Your custom additions ===
    end;
}