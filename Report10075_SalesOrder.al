report 50075 "Sales Order 10075"
{
    Caption = 'Sales Order 10075';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    DefaultLayout = RDLC;
    RDLCLayout = 'src/reportlayouts/SalesOrder10075.rdlc';

    dataset
    {
        // =======================
        // HEADER
        // =======================
        dataitem("Sales Header"; "Sales Header")
        {

            // Top-level header columns
            column(No_SalesHeader; "No.") { }
            column(UseManualNetWeight; UseManualNetWeight) { }
            column(NetWeightOverrideTotal; "Net Weight Override KG") { }
            column(NumberofUnits_SalesHeader; "Number of Units") { }

            // -----------------------
            // Sales Line (table)
            // -----------------------
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink =
                    "Document Type" = FIELD("Document Type"),
                    "Document No." = FIELD("No.");
                // You can add columns here if needed later
            }

            // -----------------------
            // Sales Comment Line (lines)
            // -----------------------
            dataitem(SalesLineComments; "Sales Comment Line")
            {
                DataItemLink =
                    "No." = FIELD("No."),
                    "Document Type" = FIELD("Document Type");
                // Add comment columns later if needed
            }

            // -----------------------
            // AllowanceLine (Integer)
            // -----------------------
            dataitem(AllowanceLine; Integer)
            {
                // Fill if you have allowance-related logic
            }

            // -----------------------
            // Extra Sales Comment Line
            // -----------------------
            dataitem("Sales Comment Line"; "Sales Comment Line")
            {
                DataItemLink =
                    "No." = FIELD("No."),
                    "Document Type" = FIELD("Document Type");
            }

            // -----------------------
            // CopyLoop -> PageLoop for header sections
            // -----------------------
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);

                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = SORTING(Number);

                    // Company pictures
                    column(CompanyInfo2Picture; CompanyInfo2.Picture) { }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture) { }
                    column(CompanyInfoPicture; CompanyInfo3.Picture) { }

                    // Company address
                    column(CompanyAddress1; CompanyAddress[1]) { }
                    column(CompanyAddress2; CompanyAddress[2]) { }
                    column(CompanyAddress3; CompanyAddress[3]) { }
                    column(CompanyAddress4; CompanyAddress[4]) { }
                    column(CompanyAddress5; CompanyAddress[5]) { }
                    column(CompanyAddress6; CompanyAddress[6]) { }
                    column(CompanyAddress7; CompanyAddress[7]) { }
                    column(CompanyAddress8; CompanyAddress[8]) { }

                    // Copy text
                    column(CopyTxtCol; CopyTxt) { }

                    // Bill-to address
                    column(BillToAddress1; BillToAddress[1]) { }
                    column(BillToAddress2; BillToAddress[2]) { }
                    column(BillToAddress3; BillToAddress[3]) { }
                    column(BillToAddress4; BillToAddress[4]) { }
                    column(BillToAddress5; BillToAddress[5]) { }
                    column(BillToAddress6; BillToAddress[6]) { }
                    column(BillToAddress7; BillToAddress[7]) { }
                    column(BillToAddress8; BillToAddress[8]) { }

                    // Shipment date text
                    column(ShptDate_SalesHeader; ShipmentDateTxt) { }

                    // Ship-to address
                    column(ShipToAddress1; ShipToAddress[1]) { }
                    column(ShipToAddress2; ShipToAddress[2]) { }
                    column(ShipToAddress3; ShipToAddress[3]) { }
                    column(ShipToAddress4; ShipToAddress[4]) { }
                    column(ShipToAddress5; ShipToAddress[5]) { }
                    column(ShipToAddress6; ShipToAddress[6]) { }
                    column(ShipToAddress7; ShipToAddress[7]) { }
                    column(ShipToAddress8; ShipToAddress[8]) { }

                    // Misc header fields
                    column(BilltoCustNo_SalesHeader; "Sales Header"."Bill-to Customer No.") { }
                    column(ExtDocNo_SalesHeader; "Sales Header"."External Document No.") { }
                    column(SalesPurchPersonName; SalesPurchPerson.Name) { }
                    column(OrderDate_SalesHeader; CustDateFormat) { }
                    column(ShipmentMethodDesc; ShipmentMethod.Description) { }
                    column(PaymentTermsDesc; PaymentTerms.Description) { }
                    column(TaxRegLabelCol; TaxRegLabel) { }
                    column(TaxRegNoCol; TaxRegNo) { }
                    column(CopyNoCol; CopyNo) { }
                    column(CustTaxIdentificationType; FORMAT(Cust."Tax Identification Type")) { }

                    // Caption/label columns
                    column(SoldCaption; SoldCaptionTxt) { }
                    column(ToCaption; ToCaptionTxt) { }
                    column(ShipDateCaption; ShipDateCaptionTxt) { }
                    column(CustomerIDCaption; CustomerIDCaptionTxt) { }
                    column(PONumberCaption; PONumberCaptionTxt) { }
                    column(SalesPersonCaption; SalesPersonCaptionTxt) { }
                    column(ShipCaption; ShipCaptionTxt) { }
                    column(SalesOrderCaption; SalesOrderCaptionTxt) { }
                    column(SalesOrderNumberCaption; SalesOrderNumberCaptionTxt) { }
                    column(SalesOrderDateCaption; SalesOrderDateCaptionTxt) { }
                    column(PageCaption; PageCaptionTxt) { }
                    column(ShipViaCaption; ShipViaCaptionTxt) { }
                    column(TermsCaption; TermsCaptionTxt) { }
                    column(PODateCaption; PODateCaptionTxt) { }
                    column(TaxIdentTypeCaption; TaxIdentTypeCaptionTxt) { }

                    // More header fields
                    column(PackageTrackingNo; "Sales Header"."Package Tracking No.") { }
                    column(AppointmentTime; "Sales Header"."Appointment Time") { }
                    column(WeightLabelCol; WeightLabel) { }
                    column(Incoterms; "Sales Header".INCOTERMS) { }
                    column(SalesInvoiceLegal1; SalesSetup."Sales Order Legal 1") { }
                    column(SalesInvoiceLegal2; SalesSetup."Sales Order Legal 2") { }
                    column(SalesFooterComment; "Sales Header"."Sales Documents Footer Comment") { }
                    column(SalesInvoiceLegal3; SalesSetup."Sales Order Legal 3") { }
                    column(CSR; RespCenter.Name) { }
                    column(AddressFooter; CompanyInformation."Document Address Footer") { }

                    trigger OnAfterGetRecord()
                    begin
                        // Here you normally fill CopyTxt, ShipmentDateTxt, CustDateFormat, addresses, etc.
                        // For now this is left as skeleton; you can wire up Format Address and your own logic.
                    end;
                }
            }

            // =======================
            // Integer SalesLine (Temp lines, totals, etc.)
            // =======================
            dataitem(SalesLine; Integer)
            {
                // Footer / lines-level fields based on TempSalesLine and totals
                column(PrintFooter; PrintFooter) { }
                column(AmountExclInvDisc; AmountExclInvDisc) { }

                column(TempSalesLineNo; TempSalesLine."No.") { }
                column(TempSalesLineUOM; TempSalesLine."Unit of Measure") { }
                column(TempSalesLineQuantity; TempSalesLineQuantity) { }
                column(UnitPriceToPrint; UnitPriceToPrint) { }
                column(TempSalesLineDesc; TempSalesLineDesc) { }
                column(TempSalesLineDocumentNo; TempSalesLine."Document No.") { }
                column(TempSalesLineLineNo; TempSalesLine."Line No.") { }

                column(AsmInfoExistsForLine; AsmInfoExistsForLine) { }
                column(TaxLiable; TaxLiable) { }
                column(TempSalesLineLineAmtTaxLiable; TempSalesLine."Line Amount" - TaxLiable) { }
                column(TempSalesLineInvDiscAmt; TempSalesLine."Inv. Discount Amount") { }
                column(TaxAmount; TaxAmount) { }
                column(TempSalesLineLineAmtTaxAmtInvDiscAmt; TempSalesLine."Line Amount" + TaxAmount - TempSalesLine."Inv. Discount Amount" + AllowanceAmount) { }

                column(BreakdownTitle; BreakdownTitle) { }
                column(BreakdownLabel1; BreakdownLabel[1]) { }
                column(BreakdownLabel2; BreakdownLabel[2]) { }
                column(BreakdownLabel3; BreakdownLabel[3]) { }
                column(BreakdownLabel4; BreakdownLabel[4]) { }
                column(BreakdownAmt1; BreakdownAmt[1]) { }
                column(BreakdownAmt2; BreakdownAmt[2]) { }
                column(BreakdownAmt3; BreakdownAmt[3]) { }
                column(BreakdownAmt4; BreakdownAmt[4]) { }
                column(AllowanceAmount; AllowanceAmount) { }
                column(TotalTaxLabel; TotalTaxLabel) { }

                // Line caption labels
                column(ItemNoCaption; ItemNoCaptionTxt) { }
                column(UnitCaption; UnitCaptionTxt) { }
                column(DescriptionCaption; DescriptionCaptionTxt) { }
                column(QuantityCaption; QuantityCaptionTxt) { }
                column(UnitPriceCaption; UnitPriceCaptionTxt) { }
                column(TotalPriceCaption; TotalPriceCaptionTxt) { }
                column(SubtotalCaption; SubtotalCaptionTxt) { }
                column(InvoiceDiscountCaption; InvoiceDiscountCaptionTxt) { }
                column(TotalCaption; TotalCaptionTxt) { }
                column(AmtSubjecttoSalesTaxCptn; AmtSubjecttoSalesTaxCptnTxt) { }
                column(AmtExemptfromSalesTaxCptn; AmtExemptfromSalesTaxCptnTxt) { }

                // Extra line fields
                column(OffInvoiceAllowanceCode; TempSalesLine."Off-Invoice Allowance Code") { }
                column(Brand; TempSalesLine.Brand) { }
                column(CaseCountPack; TempSalesLine."Case Count/Pack") { }
                column(CasePerLayer; TempSalesLine."Cases Per Layer") { }
                column(CasePerPallet; TempSalesLine."Cases Per Pallet") { }
                column(CalculatedLayers; TempSalesLine."Calculated Layers") { }
                column(CalculatedPallets; TempSalesLine."Calculated Pallets") { }
                column(PalletTotal; PalletTotal) { }
                column(TotalCaseGrossWeight; ROUND(TotalCaseGrossWeight)) { }
                column(TotalCaseNetWeight; ROUND(TotalCaseNetWeight)) { }
                column(TotalCubic; TotalCubic) { }
                column(TotalCases; TotalCases) { }
                column(Cubic; TempSalesLine.Cubic) { }
                column(CaseNetWeight; TempSalesLine."Case Net Weight") { }
                column(CubicLineTotal; CubicLineTotal) { }
                column(PalletLineTotal; PalletLineTotal) { }
                column(NetWeightLineTotal; NetWeightLineTotal) { }
                column(PlantNo; PlantNo) { }
                column(LineDiscountDescription; TempSalesLine."Line Discount Description") { }
                column(LineDiscountPercent; TempSalesLine."Line Discount %") { }
                column(LineDescription2; TempSalesLine."Description 2") { }
                column(CaseGrossWeightLineTotal; CaseGrossWeightLineTotal) { }
                column(ItemPicture; ItemImage.Picture) { }
                column(NetWeightManual; TempSalesLine."Net Weight Manual") { }
                column(GrossWeightManual; TempSalesLine."Gross Weight Manual") { }
                column(CaseQtyRandomWeight; TempSalesLine."Case Qty Random Weight") { }
                column(UseCaseQtyRandomWeight; UseCaseQtyRandomWeight) { }

                trigger OnAfterGetRecord()
                begin
                    // Here you normally move through TempSalesLine/ItemImage, calculate totals, etc.
                    // Currently left as a skeleton; you can implement your existing NAV logic here.
                end;
            }

            // =======================
            // AltQtyLine (Integer)
            // =======================
            dataitem(AltQtyLine; Integer)
            {
                column(AltQtyLine_Rec; FORMAT(Number)) { }
                column(AltQtyLine_Header; AltQtyLine_HeaderTxt) { }
                column(AltQtys_1_; AltQtys[1]) { }
                column(AltQtys_2_; AltQtys[2]) { }
                column(AltQtys_3_; AltQtys[3]) { }
                column(AltQtys_4_; AltQtys[4]) { }
                column(AltQtys_5_; AltQtys[5]) { }
            }

            // =======================
            // AsmLoop (Integer)
            // =======================
            dataitem(AsmLoop; Integer)
            {
                column(AsmLineUnitOfMeasureText; GetUnitOfMeasureDescr(AsmLine."Unit of Measure Code")) { }
                column(AsmLineQuantity; AsmLine.Quantity) { }
                column(AsmLineDescription; BlanksForIndent + AsmLine.Description) { }
                column(AsmLineNo; BlanksForIndent + AsmLine."No.") { }
                column(AsmLineType; AsmLine.Type) { }
            }

            trigger OnAfterGetRecord()
            begin
                // Here you can load CompanyInfo*, addresses, Customer, SalesSetup etc.
                // For now just basic Company Info init is handled in OnInitReport.
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                    }
                }
            }
        }
    }

    var
        // Core records
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        CompanyInformation: Record "Company Information";
        Cust: Record Customer;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesSetup: Record "Sales & Receivables Setup";
        RespCenter: Record "Responsibility Center";
        TempSalesLine: Record "Sales Line" temporary;
        ItemImage: Record Item;
        AsmLine: Record "Assembly Line";

        // Address arrays
        CompanyAddress: array[8] of Text[100];
        BillToAddress: array[8] of Text[100];
        ShipToAddress: array[8] of Text[100];

        // Options
        ShowInternalInfo: Boolean;

        // Header fields / text
        UseManualNetWeight: Boolean;
        CopyTxt: Text[100];
        ShipmentDateTxt: Text[30];
        CustDateFormat: Text[30];
        TaxRegLabel: Text[50];
        TaxRegNo: Text[50];
        CopyNo: Integer;
        WeightLabel: Text[50];

        // Totals / temp line fields
        PrintFooter: Boolean;
        AmountExclInvDisc: Decimal;
        TempSalesLineQuantity: Decimal;
        UnitPriceToPrint: Decimal;
        TempSalesLineDesc: Text[100];
        AsmInfoExistsForLine: Boolean;
        TaxLiable: Decimal;
        TaxAmount: Decimal;
        AllowanceAmount: Decimal;
        BreakdownTitle: Text[100];
        BreakdownLabel: array[4] of Text[100];
        BreakdownAmt: array[4] of Decimal;
        TotalTaxLabel: Text[100];
        PalletTotal: Decimal;
        TotalCaseGrossWeight: Decimal;
        TotalCaseNetWeight: Decimal;
        TotalCubic: Decimal;
        TotalCases: Decimal;
        CubicLineTotal: Decimal;
        PalletLineTotal: Decimal;
        NetWeightLineTotal: Decimal;
        CaseGrossWeightLineTotal: Decimal;
        PlantNo: Code[20];
        UseCaseQtyRandomWeight: Boolean;

        // Alt quantities
        AltQtys: array[5] of Decimal;
        AltQtyLine_HeaderTxt: Label 'AltQtyLine';

        // AsmLoop support
        BlanksForIndent: Text[30];

        // Caption labels (use different names than NAV protected labels)
        SoldCaptionTxt: Label 'Sold';
        ToCaptionTxt: Label 'To';
        ShipDateCaptionTxt: Label 'Ship Date';
        CustomerIDCaptionTxt: Label 'Customer ID';
        PONumberCaptionTxt: Label 'PO Number';
        SalesPersonCaptionTxt: Label 'Salesperson';
        ShipCaptionTxt: Label 'Ship';
        SalesOrderCaptionTxt: Label 'Sales Order';
        SalesOrderNumberCaptionTxt: Label 'Sales Order Number';
        SalesOrderDateCaptionTxt: Label 'Sales Order Date';
        PageCaptionTxt: Label 'Page';
        ShipViaCaptionTxt: Label 'Ship Via';
        TermsCaptionTxt: Label 'Terms';
        PODateCaptionTxt: Label 'PO Date';
        TaxIdentTypeCaptionTxt: Label 'Tax Identification Type';

        ItemNoCaptionTxt: Label 'Item No.';
        UnitCaptionTxt: Label 'Unit';
        DescriptionCaptionTxt: Label 'Description';
        QuantityCaptionTxt: Label 'Quantity';
        UnitPriceCaptionTxt: Label 'Unit Price';
        TotalPriceCaptionTxt: Label 'Total Price';
        SubtotalCaptionTxt: Label 'Subtotal';
        InvoiceDiscountCaptionTxt: Label 'Invoice Discount';
        TotalCaptionTxt: Label 'Total';
        AmtSubjecttoSalesTaxCptnTxt: Label 'Amount Subject to Sales Tax';
        AmtExemptfromSalesTaxCptnTxt: Label 'Amount Exempt from Sales Tax';

    trigger OnInitReport()
    begin
        CompanyInfo1.Get();
        CompanyInfo1.CalcFields(Picture);

        CompanyInfo2.Get();
        CompanyInfo2.CalcFields(Picture);

        CompanyInfo3.Get();
        CompanyInfo3.CalcFields(Picture);

        CompanyInformation.Get();
    end;

    local procedure GetUnitOfMeasureDescr(UnitOfMeasureCode: Code[10]): Text[50]
    var
        UOM: Record "Unit of Measure";
    begin
        if UOM.Get(UnitOfMeasureCode) then
            exit(UOM.Description);
        exit(UnitOfMeasureCode);
    end;
}