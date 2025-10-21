report 50970 "AMS Certificate (Word)" //50045
{
    Caption = 'AMS Certificate';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = false;
    DefaultLayout = Word;

    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.");
            RequestFilterFields = "Document Type", "No.";

            // --- fields you already mapped in Word ---
            column(SalesOrderNo; "No.") { }
            column(DocumentType; "Document Type") { }
            column(ContactName; "Sell-to Contact") { }
            column(SellToCompany; "Sell-to Customer Name") { }

            column(ShipToAddress; "Ship-to Address") { }
            column(ShipToCity; "Ship-to City") { }
            column(ShipToCounty; "Ship-to County") { } // used for State/Province on your form
            column(ShipToPostCode; "Ship-to Post Code") { }
            column(SellToCountry; "Sell-to Country/Region Code") { }

            column(BillingReference; BillingReferenceTxt) { }
            column(NumPackagingUnits; NumPackagingUnits) { }
            column(NetWeightLb; NetWeightLb) { }
            column(RequiredTemperature; RequiredTempTxt) { }
            column(ExpirationText; ExpirationTxt) { }
            column(ReportDate; ReportDate) { }

            column(PlantNo1; Plant1) { }
            column(PlantNo2; Plant2) { }
            column(PlantNo3; Plant3) { }

            // --- extra fields you asked for (rows 2,4,5,6,19,20,21,27,28) ---
            column(AMSAccount; AMSAccountTxt) { }
            column(ContactEmail; ContactEmailTxt) { }
            column(ContactPhone; ContactPhoneTxt) { }
            column(ContactFax; ContactFaxTxt) { }

            column(CommodityDescription; CommodityDescTxt) { }
            column(HeatTreatment; HeatTreatmentTxt) { }
            column(PackagingType; PackagingTypeTxt) { }

            column(DeparturePort; DeparturePortTxt) { }
            column(TransportType; TransportTypeTxt) { }

            // (optional) true expiration date if you want it instead of text
            column(ExpirationDate; ExpirationDate) { }
            column(ExpirationDateTxt; ExpirationDateTxt) { }

            trigger OnAfterGetRecord()
            var
                SL: Record "Sales Line";
            begin
                // BILLING REFERENCE (you’re using SO No.; keep if that matches NAV)
                BillingReferenceTxt := SalesHeader."No.";

                // Totals
                Clear(NumPackagingUnits);
                Clear(NetWeightLb);

                SL.Reset();
                SL.SetRange("Document Type", SalesHeader."Document Type");
                SL.SetRange("Document No.", SalesHeader."No.");
                SL.SetRange(Type, SL.Type::Item);
                if SL.FindSet() then
                    repeat
                        // Cases count
                        if (SL."Unit of Measure Code" = 'CASE') or (SL."Unit of Measure Code" = 'CASE2') then
                            NumPackagingUnits += SL.Quantity;

                        // Net weight (uses your custom "Case Net Weight" per line)
                        NetWeightLb += Round(SL.Quantity * SL."Case Net Weight", 0.01);
                    until SL.Next() = 0;

                // Customer-based info for rows 2/4/5/6
                Clear(AMSAccountTxt);
                Clear(ContactEmailTxt);
                Clear(ContactPhoneTxt);
                Clear(ContactFaxTxt);

                if CustomerRec.Get(SalesHeader."Sell-to Customer No.") then begin
                    // If you have a real AMS account field, use it here.
                    AMSAccountTxt := CustomerRec."No."; // placeholder – replace if needed
                    ContactEmailTxt := CustomerRec."E-Mail";
                    ContactPhoneTxt := CustomerRec."Phone No.";
                    ContactFaxTxt := CustomerRec."Fax No.";
                end;

                // Commodity / Packaging (simple defaults — adjust as you like)
                CommodityDescTxt := '';
                PackagingTypeTxt := '';
                if SL.FindFirst() then begin
                    CommodityDescTxt := CopyStr(SL.Description, 1, MaxStrLen(CommodityDescTxt));
                    if SL."Unit of Measure Code" <> '' then
                        PackagingTypeTxt := SL."Unit of Measure Code"; // e.g. BOXES
                end;

                // Heat treatment – put your own logic here if you have fields
                HeatTreatmentTxt := 'Pasteurized';

                // Departure / Transport
                DeparturePortTxt := ''; // set from your data if you store it
                TransportTypeTxt := Format(SalesHeader."Transport Method");

                // (optional) real expiration date: Shipment Date + 25 days (change if needed)
                if SalesHeader."Shipment Date" <> 0D then
                    ExpirationDate := CalcDate('<+25D>', SalesHeader."Shipment Date")
                else
                    ExpirationDate := 0D;
                ExpirationDateTxt := Format(ExpirationDate, 0, 9); // locale-friendly
            end;
        }
    }

    requestpage { layout { } }

    var
        // cache for plant numbers passed from your page action
        ParamCache: Codeunit "AMS Cert Param Cache";
        Plant1: Code[20];
        Plant2: Code[20];
        Plant3: Code[20];
        IncludeLunchitas: Boolean;

        // Derived values
        BillingReferenceTxt: Text[50];
        NumPackagingUnits: Decimal;
        NetWeightLb: Decimal;

        RequiredTempTxt: Label '32° - 37° (F)';
        ExpirationTxt: Label '25 Days of Shelf Life';
        ReportDate: Date;

        // Added fields
        CustomerRec: Record Customer;

        AMSAccountTxt: Text[30];
        ContactEmailTxt: Text[80];
        ContactPhoneTxt: Text[30];
        ContactFaxTxt: Text[30];

        CommodityDescTxt: Text[100];
        HeatTreatmentTxt: Text[50];
        PackagingTypeTxt: Text[50];

        DeparturePortTxt: Text[50];
        TransportTypeTxt: Text[50];

        ExpirationDate: Date;
        ExpirationDateTxt: Text[30];

    trigger OnPreReport()
    begin
        ParamCache.GetPlants(Plant1, Plant2, Plant3, IncludeLunchitas);
        ReportDate := Today();
    end;
}
