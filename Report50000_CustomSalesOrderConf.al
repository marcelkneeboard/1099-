report 50000 "Custom Sales - Order Conf."
{
    Caption = 'Sales - Confirmation (Custom)';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    DefaultLayout = RDLC;
    RDLCLayout = 'src/reportlayouts/testreport.rdlc';

    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            DataItemTableView = WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Sell-to Customer No.";

            // === Header fields ===
            column(DocumentType_SalesHeader; "Document Type") { }
            column(No_SalesHeader; "No.") { }
            column(No1_SalesHeader; "No.") { } // alias needed by RDLC
            column(BilltoCustNo_SalesHeader; "Bill-to Customer No.") { }
            column(SelltoCustNo_SalesHeader; "Sell-to Customer No.") { }
            column(DocumentDate_SalesHeader; "Document Date") { }
            column(OrderDate_SalesHeader; "Order Date") { }
            column(ShipmentDate_SalesHeader; "Shipment Date") { }
            column(ShptDate_SalesHeader; "Shipment Date") { } // NEW alias for layout
            column(YourReference_SalesHeader; "Your Reference") { }
            column(PricesIncVAT_SalesHeader; "Prices Including VAT") { }
            column(PricesInclVAT_SalesHeader; "Prices Including VAT") { } // RDLC alias
            column(VATRegistrationNo_SalesHeader; "VAT Registration No.") { }

            // *** ADDED: RDLC is referring to ExtDocNo_SalesHeader ***
            column(ExtDocNo_SalesHeader; "External Document No.") { }
            // Extra alias (safe): some layouts use a different name
            column(ExternalDocumentNo_SalesHeader; "External Document No.") { }

            // Variables used by RDLC
            column(VATNoText; VATNoText) { }
            column(OutputNo; OutputNo) { }
            column(CopyNo; OutputNo) { } // alias for RDLC grouping
            column(TotalAmtInclVAT; TotalAmtInclVAT) { }
            column(ReferenceText; ReferenceText) { }
            column(PageCaption; PageCaptionTxt) { }
            column(CopyTxt; CopyTxt) { } // used by HeaderCompanyAddInfo
            column(TaxRegLabel; TaxRegLabelTxt) { } // label for VAT text
            column(TaxRegNo; CompanyInfo."VAT Registration No.") { } // value

            // Company info
            column(CompanyName; CompanyInfo.Name) { }
            column(CompanyInfoPhoneNo; CompanyInfo."Phone No.") { }
            column(CompanyInfoEmail; CompanyInfo."E-Mail") { }
            column(CompanyInfoHomePage; CompanyInfo."Home Page") { }
            column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.") { }
            column(CompanyInfoGiroNo; CompanyInfo."Giro No.") { }
            column(CompanyInfoBankName; CompanyInfo."Bank Name") { }
            column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.") { }

            // All picture aliases used by RDLC
            column(CompanyInfo1Picture; CompanyInfo.Picture) { }
            column(CompanyInfoPicture; CompanyInfo.Picture) { }
            column(CompanyInfo2Picture; CompanyInfo.Picture) { }
            column(CompanyInfo3Picture; CompanyInfo.Picture) { }

            // Company address
            column(CompanyAddr1; CompanyAddr[1]) { }
            column(CompanyAddr2; CompanyAddr[2]) { }
            column(CompanyAddr3; CompanyAddr[3]) { }
            column(CompanyAddr4; CompanyAddr[4]) { }
            column(CompanyAddr5; CompanyAddr[5]) { }
            column(CompanyAddr6; CompanyAddr[6]) { }
            column(CompanyAddr7; CompanyAddr[7]) { }
            column(CompanyAddr8; CompanyAddr[8]) { }

            // Aliases for RDLC (CompanyAddress1..8)
            column(CompanyAddress1; CompanyAddr[1]) { }
            column(CompanyAddress2; CompanyAddr[2]) { }
            column(CompanyAddress3; CompanyAddr[3]) { }
            column(CompanyAddress4; CompanyAddr[4]) { }
            column(CompanyAddress5; CompanyAddr[5]) { }
            column(CompanyAddress6; CompanyAddr[6]) { }
            column(CompanyAddress7; CompanyAddr[7]) { }
            column(CompanyAddress8; CompanyAddr[8]) { }

            // Customer + Ship-to addresses
            column(CustAddr1; CustAddr[1]) { }
            column(CustAddr2; CustAddr[2]) { }
            column(CustAddr3; CustAddr[3]) { }
            column(CustAddr4; CustAddr[4]) { }
            column(CustAddr5; CustAddr[5]) { }
            column(CustAddr6; CustAddr[6]) { }
            column(CustAddr7; CustAddr[7]) { }
            column(CustAddr8; CustAddr[8]) { }

            // Bill-to address aliases used by layout (BillToAddress1..8)
            column(BillToAddress1; CustAddr[1]) { }
            column(BillToAddress2; CustAddr[2]) { }
            column(BillToAddress3; CustAddr[3]) { }
            column(BillToAddress4; CustAddr[4]) { }
            column(BillToAddress5; CustAddr[5]) { }
            column(BillToAddress6; CustAddr[6]) { }
            column(BillToAddress7; CustAddr[7]) { }
            column(BillToAddress8; CustAddr[8]) { }

            column(CustTaxIdentificationType; Cust."Tax Identification Type") { }
            column(PmtTermsDesc; PmtTermsDesc) { }
            column(PaymentTermsDesc; PmtTermsDesc) { } // alias
            column(ShipmentMethodDesc; ShipmentMethodDesc) { }
            column(PrepmtPmtTermsDesc; PrepmtPmtTermsDesc) { }

            column(ShipToAddr1; ShipToAddr[1]) { }
            column(ShipToAddr2; ShipToAddr[2]) { }
            column(ShipToAddr3; ShipToAddr[3]) { }
            column(ShipToAddr4; ShipToAddr[4]) { }
            column(ShipToAddr5; ShipToAddr[5]) { }
            column(ShipToAddr6; ShipToAddr[6]) { }
            column(ShipToAddr7; ShipToAddr[7]) { }
            column(ShipToAddr8; ShipToAddr[8]) { }

            // Aliases to match RDLC (ShipToAddress1..8)
            column(ShipToAddress1; ShipToAddr[1]) { }
            column(ShipToAddress2; ShipToAddr[2]) { }
            column(ShipToAddress3; ShipToAddr[3]) { }
            column(ShipToAddress4; ShipToAddr[4]) { }
            column(ShipToAddress5; ShipToAddr[5]) { }
            column(ShipToAddress6; ShipToAddr[6]) { }
            column(ShipToAddress7; ShipToAddr[7]) { }
            column(ShipToAddress8; ShipToAddr[8]) { }

            // Captions / header texts
            column(OrderNoCaption; OrderNoCaptionTxt) { }
            column(DocDateCaption; DocDateCaptionTxt) { }
            column(ShipmentDateCaption; ShipmentDateCaptionTxt) { }
            column(PhoneNoCaption; PhoneNoCaptionTxt) { }
            column(GiroNoCaption; GiroNoCaptionTxt) { }
            column(BankNameCaption; BankNameCaptionTxt) { }
            column(BankAccNoCaption; BankAccNoCaptionTxt) { }
            column(ShiptoAddrCaption; ShiptoAddrCaptionTxt) { }
            column(SelltoCustNo_SalesHeaderCaption; SelltoCustNo_SalesHeaderCaptionTxt) { }
            column(BilltoCustNo_SalesHeaderCaption; BilltoCustNo_SalesHeaderCaptionTxt) { }
            column(PricesIncVAT_SalesHeaderCaption; PricesIncVAT_SalesHeaderCaptionTxt) { }
            column(TaxIdentTypeCaption; TaxIdentTypeCaptionTxt) { }
            column(EmailCaption; EmailCaptionTxt) { }
            column(HomePageCaption; HomePageCaptionTxt) { }
            column(PmtTermsDescCaption; PmtTermsDescCaptionTxt) { }
            column(PrepmtPmtTermsDescCaption; PrepmtPmtTermsDescCaptionTxt) { }
            column(ShpMethodDescCaption; ShpMethodDescCaptionTxt) { }
            column(VATAmtSpecCaption; VATAmtSpecCaptionTxt) { }
            column(VALSpecLCYHeader; VALSpecLCYHeaderTxt) { }
            column(VALVATBaseLCY; VALVATBaseLCY) { }
            column(VALVATAmountLCY; VALVATAmountLCY) { }
            column(VALExchRate; VALExchRateTxt) { }
            column(PrepaymentVATAmtSpecCaption; PrepaymentVATAmtSpecCaptionTxt) { }
            column(PrepaymentSpecCaption; PrepaymentSpecCaptionTxt) { }
            column(DescriptionCaption; DescriptionCaptionTxt) { }
            column(GLAccNoCaption; GLAccNoCaptionTxt) { }
            column(HdrDimCaption; HdrDimCaptionTxt) { }

            // Prepayment totals / fields
            column(PrepmtVATAmt; PrepmtVATAmt) { }
            column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT) { }
            column(PrepmtVATBaseAmount; PrepmtVATBaseAmount) { }

            // Prepayment invoice buffer fields
            column(PrepmtInvBufGLAccNo; PrepmtInvBufGLAccNo) { }
            column(PrepmtInvBufDesc; PrepmtInvBufDesc) { }
            column(PrepmtInvBufAmt; PrepmtInvBufAmt) { }
            column(PrepmtInvBufAmtVATAmtFormat; PrepmtInvBufAmtVATAmtFormat) { }

            // Extra VAT text field used by layout
            column(VATAmtText_VATAmountLine; VATAmtText_VATAmountLine) { }

            // Flag used by layout
            column(OrderConfirmation; OrderConfirmation) { }

            // Salesperson info
            column(SalesPersonText; SalesPersonText) { }
            column(SalesPersonTextCol; SalesPersonText) { }
            column(SalesPurchPersonName; SalesPurchPerson.Name) { }

            // === Lines ===
            dataitem(SalesLine; "Sales Line")
            {
                DataItemLinkReference = SalesHeader;
                DataItemLink =
                    "Document Type" = FIELD("Document Type"),
                    "Document No." = FIELD("No.");

                column(LineNo_SalesLine; "Line No.") { }
                column(TempSalesLineNo; "Line No.") { } // alias for layout
                column(No2_SalesLine; "No.") { }
                column(TempSalesLineDocumentNo; "Document No.") { }
                column(TempSalesLineLineNo; "Line No.") { }
                column(SalesLineDesc_SalesLine; Description) { }
                column(Quantity_SalesLine; Quantity) { }
                column(UnitofMeasure_SalesLine; "Unit of Measure") { }
                column(UnitPrice_SalesLine; "Unit Price") { }
                column(LineDiscount_SalesLine; "Line Discount %") { }
                column(LineAmt_SalesLine; "Line Amount") { }
                column(AllowInvDisc_SalesLine; "Allow Invoice Disc.") { }
                column(VATIdentifier_SalesLine; "VAT Identifier") { }
                column(Type_SalesLine; FORMAT(Type)) { }
                column(Brand; Brand) { }
                column(OffInvoiceAllowanceCode; OffInvoiceAllowanceCode) { }
                column(AltQtyLine_Header; AltQtyLine_Header) { }

                // Formatted amounts
                column(SalesLineLineAmountFormat; FORMAT("Line Amount")) { }
                column(SalesLineInvDiscountAmtFormat; FORMAT("Inv. Discount Amount")) { }
                column(SalesLineLineAmtInvDiscAmtFormat; FORMAT("Line Amount" - "Inv. Discount Amount")) { }

                column(LineAmtInvDiscAmtVATAmt; LineAmtInvDiscAmtVATAmt) { }
                column(VATDiscountAmt; VATDiscountAmt) { }
                column(VATBaseAmt; VATBaseAmt) { }
                column(AllwInvDiscformat_SalesLine; FORMAT("Allow Invoice Disc.")) { }
                column(VATBaseDisc_SalesHeader; SalesHeader."VAT Base Discount %") { }

                // Assembly-related fields
                column(AsmInfoExistsForLine; AsmInfoExistsForLine) { }
                column(AsmLineDescription; AsmLineDescription) { }
                column(AsmLineNo; AsmLineNo) { }
                column(AsmLineType; AsmLineType) { }
                column(AsmLineQuantity; AsmLineQuantity) { }
                column(AsmLineUnitOfMeasureText; AsmLineUnitOfMeasureText) { }

                // === NNC totals ===
                column(NNCSalesLineLineAmt; NNC_SalesLineLineAmt) { }
                column(NNCSalesLineInvDiscAmt; NNC_SalesLineInvDiscAmt) { }
                column(NNCTotalLCY; NNC_TotalLCY) { }
                column(NNCTotalExclVAT; NNC_TotalExclVAT) { }
                column(NNCVATAmt; NNC_VATAmt) { }
                column(NNCPmtDiscOnVAT; NNC_PmtDiscOnVAT) { }
                column(NNCTotalInclVAT2; NNC_TotalInclVAT2) { }
                column(NNCTotalExclVAT2; NNC_TotalExclVAT2) { }
                column(NNCVatAmt2; NNC_VatAmt2) { }

                // VAT total used by layout
                column(VATAmt; VATAmt) { }

                // Extra VAT amount fields used in layout
                column(VATAmountLineVAT; VATAmountLineVAT) { }
                column(VATAmtLineLineAmt; VATAmtLineLineAmt) { }
                column(VATAmtLineInvDiscAmt; VATAmtLineInvDiscAmt) { }
                column(VATAmtLineInvDiscBaseAmt; VATAmtLineInvDiscBaseAmt) { }
                column(VATAmtLineVATBase; VATAmtLineVATBase) { }
                column(VATAmtLineVATAmt; VATAmtLineVATAmt) { }
                column(VATAmtLineVATIdentifier; VATAmtLineVATIdentifier) { }
                column(VATIdentifier_VATAmtLine; VATIdentifier_VATAmtLine) { }
                column(VAT_VATAmountLine; VAT_VATAmountLine) { }
                column(VAT_VATAmountLine_2; VAT_VATAmountLine) { } // alias

                // Prepayment VAT fields
                column(PrepmtVATAmtLineLineAmt; PrepmtVATAmtLineLineAmt) { }
                column(PrepmtVATAmtLineVATBase; PrepmtVATAmtLineVATBase) { }
                column(PrepmtVATAmtLineVAT; PrepmtVATAmtLineVAT) { }
                column(PrepmtVATAmtLineVATAmt; PrepmtVATAmtLineVATAmt) { }
                column(PrepmtVATAmtLineVATIdent; PrepmtVATAmtLineVATIdent) { }

                // Plain prepayment line amount
                column(PrepmtLineAmount; PrepmtLineAmount) { }

                // Captions / text for lines
                column(SalesLineDesc_SalesLineCaption; FIELDCAPTION(Description)) { }
                column(No_SalesLineCaption; FIELDCAPTION("No.")) { }
                column(Quantity_SalesLineCaption; QuantityCaptionTxt) { }
                column(UnitofMeasure_SalesLineCaption; FIELDCAPTION("Unit of Measure")) { }
                column(AllowInvDisc_SalesLineCaption; FIELDCAPTION("Allow Invoice Disc.")) { }
                column(VATIdentifier_SalesLineCaption; FIELDCAPTION("VAT Identifier")) { }
                column(UnitPriceCaption; UnitPriceCaptionTxt) { }
                column(DiscPercentCaption; DiscPercentCaptionTxt) { }
                column(AllowInvDiscCaption; AllowInvDiscCaptionTxt) { }
                column(AmtCaption; AmtCaptionTxt) { }
                column(SubtotalCaption; SubtotalCaptionTxt) { }
                column(InvDiscAmtCaption; InvDiscAmtCaptionTxt) { }
                column(TotalText; TotalTextTxt) { }
                column(TotalExclVATText; TotalExclVATTextTxt) { }
                column(TotalInclVATText; TotalInclVATTextTxt) { }
                column(PmtDiscOnVATCaption; PmtDiscOnVATCaptionTxt) { }
                column(VATAmtLineVATAmtText; VATAmtLineVATAmtTextTxt) { }
                column(VATIdentCaption; VATIdentCaptionTxt) { }
                column(VATPercentCaption; VATPercentCaptionTxt) { }
                column(LineAmtCaption; LineAmtCaptionTxt) { }
                column(InvDiscBaseCaption; InvDiscBaseCaptionTxt) { }
                column(VATBaseCaption; VATBaseCaptionTxt) { }
                column(VATAmtCaption; VATAmtCaptionTxt) { }
                column(TotalCaption; TotalCaptionTxt) { }
                column(PrepmtVATAmtLineVATAmtTxt; PrepmtVATAmtLineVATAmtTextTxt) { }

                trigger OnAfterGetRecord()
                begin
                    AsmInfoExistsForLine := false;
                    AsmLineDescription := '';
                    AsmLineNo := '';
                    AsmLineType := 0;
                    AsmLineQuantity := 0;
                    AsmLineUnitOfMeasureText := '';

                    NNC_SalesLineLineAmt := "Line Amount";
                    NNC_SalesLineInvDiscAmt := "Inv. Discount Amount";

                    VATAmt := 0;

                    VATAmtLineLineAmt := "Line Amount" - "Inv. Discount Amount";
                    VATAmtLineInvDiscAmt := "Inv. Discount Amount";
                    VATAmtLineInvDiscBaseAmt := VATAmtLineLineAmt;
                    VATAmtLineVATBase := VATAmtLineLineAmt;
                    VATAmountLineVAT := VATAmt;
                    VATAmtLineVATAmt := VATAmt;

                    VATAmtLineVATIdentifier := "VAT Identifier";
                    VATIdentifier_VATAmtLine := "VAT Identifier";

                    VAT_VATAmountLine := VATAmt;

                    PrepmtVATAmtLineLineAmt := 0;
                    PrepmtVATAmtLineVATBase := 0;
                    PrepmtVATAmtLineVAT := 0;
                    PrepmtVATAmtLineVATAmt := 0;
                    PrepmtVATAmtLineVATIdent := '';

                    PrepmtLineAmount := 0;

                    LineAmtInvDiscAmtVATAmt :=
                      "Line Amount" - "Inv. Discount Amount" + VATAmt;

                    VATDiscountAmt := 0;
                    VATBaseAmt := 0;

                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalInclVAT2 := 0;
                    NNC_VatAmt2 := 0;
                    NNC_TotalExclVAT2 := 0;

                    Brand := '';
                    OffInvoiceAllowanceCode := '';
                    AltQtyLine_Header := false;
                end;
            }

            dataitem(DimensionLoop2; Integer)
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));

                column(DimText_DimLoop2; DimText) { }
                column(DimText; DimText) { }
                column(LineDimCaption; LineDimCaptionTxt) { }
                column(DimensionLoop1Number; Number) { }
            }

            dataitem(PrepmtDimLoop; Integer)
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));

                column(DimText_PrepmtDimLoop; PrepmtDimText) { }
                column(PrepmtLineDimCaption; PrepmtLineDimCaptionTxt) { }
                column(TotalExclVATText_PrepmtLoop; TotalExclVATTextTxt) { }
                column(TotalInclVATText1_PrepmtLoop; TotalInclVATTextTxt) { }

                trigger OnAfterGetRecord()
                begin
                    PrepmtDimText := '';
                end;
            }

            trigger OnAfterGetRecord()
            begin
                OutputNo := 1;

                CopyTxt := '';
                if OutputNo > 1 then
                    CopyTxt := 'Copy';

                Clear(Cust);
                if "Bill-to Customer No." <> '' then
                    Cust.Get("Bill-to Customer No.");

                Clear(CompanyAddr);
                Clear(CustAddr);
                Clear(ShipToAddr);

                FormatAddress.Company(CompanyAddr, CompanyInfo);
                FormatAddress.SalesHeaderBillTo(CustAddr, SalesHeader);

                FormatAddress.SalesHeaderShipTo(CustAddr, ShipToAddr, SalesHeader);

                SalesPersonText := '';
                if "Salesperson Code" <> '' then
                    if SalesPurchPerson.Get("Salesperson Code") then
                        SalesPersonText := SalesPurchPerson.Name;

                TotalAmtInclVAT := "Amount Including VAT";

                VALVATBaseLCY := 0;
                VALVATAmountLCY := 0;
                VALExchRateTxt := '';

                PrepmtVATAmt := 0;
                PrepmtTotalAmountInclVAT := 0;
                PrepmtVATBaseAmount := 0;

                PrepmtInvBufGLAccNo := '';
                PrepmtInvBufDesc := '';
                PrepmtInvBufAmt := 0;
                PrepmtInvBufAmtVATAmtFormat := Format(PrepmtInvBufAmt + PrepmtVATAmt);

                VATAmtText_VATAmountLine := Format(VATAmtLineVATAmtTextTxt);
                OrderConfirmation := true;

                ReferenceText := "Your Reference";
                VATNoText := CompanyInfo."VAT Registration No.";

                PmtTermsDesc := '';
                if "Payment Terms Code" <> '' then
                    if PaymentTerms.Get("Payment Terms Code") then
                        PmtTermsDesc := PaymentTerms.Description;

                PrepmtPmtTermsDesc := '';
                if "Prepmt. Payment Terms Code" <> '' then
                    if PaymentTerms.Get("Prepmt. Payment Terms Code") then
                        PrepmtPmtTermsDesc := PaymentTerms.Description;

                ShipmentMethodDesc := '';
                if "Shipment Method Code" <> '' then
                    if ShipmentMethod.Get("Shipment Method Code") then
                        ShipmentMethodDesc := ShipmentMethod.Description;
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
        CompanyInfo: Record "Company Information";
        Cust: Record Customer;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        PaymentTerms: Record "Payment Terms";
        ShipmentMethod: Record "Shipment Method";
        FormatAddress: Codeunit "Format Address";

        CompanyAddr: array[8] of Text[100];
        CustAddr: array[8] of Text[100];
        ShipToAddr: array[8] of Text[100];

        ShowInternalInfo: Boolean;
        SalesPersonText: Text[100];

        OutputNo: Integer;

        DimText: Text[250];
        LineDimCaptionTxt: Label 'Line dimensions';
        PrepmtDimText: Text[250];
        PrepmtLineDimCaptionTxt: Label 'Prepayment line dimensions';

        AsmInfoExistsForLine: Boolean;
        AsmLineDescription: Text[250];
        AsmLineNo: Code[20];
        AsmLineType: Integer;
        AsmLineQuantity: Decimal;
        AsmLineUnitOfMeasureText: Text[50];

        NNC_SalesLineLineAmt: Decimal;
        NNC_SalesLineInvDiscAmt: Decimal;
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_VatAmt2: Decimal;
        NNC_TotalExclVAT2: Decimal;

        VATAmt: Decimal;
        LineAmtInvDiscAmtVATAmt: Decimal;
        VATDiscountAmt: Decimal;
        VATBaseAmt: Decimal;
        VATAmtLineVATIdentifier: Code[20];
        VATAmountLineVAT: Decimal;
        VATAmtLineLineAmt: Decimal;
        VATAmtLineInvDiscAmt: Decimal;
        VATAmtLineInvDiscBaseAmt: Decimal;
        VATAmtLineVATBase: Decimal;
        VATAmtLineVATAmt: Decimal;
        VATIdentifier_VATAmtLine: Code[20];
        VAT_VATAmountLine: Decimal;
        TotalAmtInclVAT: Decimal;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VATAmtText_VATAmountLine: Text[50];

        PrepmtVATAmtLineLineAmt: Decimal;
        PrepmtVATAmtLineVATBase: Decimal;
        PrepmtVATAmtLineVAT: Decimal;
        PrepmtVATAmtLineVATAmt: Decimal;
        PrepmtVATAmtLineVATIdent: Code[20];

        PrepmtVATAmt: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtVATBaseAmount: Decimal;

        PrepmtLineAmount: Decimal;

        PrepmtInvBufGLAccNo: Code[20];
        PrepmtInvBufDesc: Text[100];
        PrepmtInvBufAmt: Decimal;
        PrepmtInvBufAmtVATAmtFormat: Text[50];

        OrderConfirmation: Boolean;

        PmtTermsDesc: Text[100];
        ShipmentMethodDesc: Text[100];
        PrepmtPmtTermsDesc: Text[100];
        ReferenceText: Text[100];
        VATNoText: Text[50];
        CopyTxt: Text[50];

        Brand: Text[50];
        OffInvoiceAllowanceCode: Code[20];
        AltQtyLine_Header: Boolean;

        OrderNoCaptionTxt: Label 'Order No.';
        DocDateCaptionTxt: Label 'Document Date';
        ShipmentDateCaptionTxt: Label 'Shipment Date';
        PhoneNoCaptionTxt: Label 'Phone No.';
        GiroNoCaptionTxt: Label 'Giro No.';
        BankNameCaptionTxt: Label 'Bank Name';
        BankAccNoCaptionTxt: Label 'Bank Account No.';
        QuantityCaptionTxt: Label 'Quantity';
        UnitPriceCaptionTxt: Label 'Unit Price';
        DiscPercentCaptionTxt: Label 'Disc. %';
        AllowInvDiscCaptionTxt: Label 'Allow Inv. Disc.';
        AmtCaptionTxt: Label 'Amount';
        SubtotalCaptionTxt: Label 'Subtotal';
        InvDiscAmtCaptionTxt: Label 'Inv. Disc. Amount';
        TotalTextTxt: Label 'Total';
        TotalExclVATTextTxt: Label 'Total Excl. VAT';
        TotalInclVATTextTxt: Label 'Total Incl. VAT';
        PmtDiscOnVATCaptionTxt: Label 'Pmt. Disc. on VAT';
        VATAmtLineVATAmtTextTxt: Label 'VAT Amount';
        ShiptoAddrCaptionTxt: Label 'Ship-to Address';
        SelltoCustNo_SalesHeaderCaptionTxt: Label 'Sell-to Customer No.';
        BilltoCustNo_SalesHeaderCaptionTxt: Label 'Bill-to Customer No.';
        PricesIncVAT_SalesHeaderCaptionTxt: Label 'Prices Including VAT';
        TaxIdentTypeCaptionTxt: Label 'Tax Identification Type';
        EmailCaptionTxt: Label 'E-Mail';
        HomePageCaptionTxt: Label 'Home Page';
        PmtTermsDescCaptionTxt: Label 'Payment Terms';
        PrepmtPmtTermsDescCaptionTxt: Label 'Prepayment Payment Terms';
        ShpMethodDescCaptionTxt: Label 'Shipment Method';
        VATAmtSpecCaptionTxt: Label 'VAT Amount Specification';
        VATIdentCaptionTxt: Label 'VAT Identifier';
        VATPercentCaptionTxt: Label 'VAT %';
        LineAmtCaptionTxt: Label 'Line Amount';
        InvDiscBaseCaptionTxt: Label 'Inv. Disc. Base Amount';
        VATBaseCaptionTxt: Label 'VAT Base Amount';
        VATAmtCaptionTxt: Label 'VAT Amount';
        TotalCaptionTxt: Label 'Total';
        VALSpecLCYHeaderTxt: Label 'VAT Amount Specification (LCY)';
        VALExchRateTxt: Text[50];
        PrepaymentVATAmtSpecCaptionTxt: Label 'Prepayment VAT Amount Specification';
        PrepaymentSpecCaptionTxt: Label 'Prepayment Specification';
        DescriptionCaptionTxt: Label 'Description';
        GLAccNoCaptionTxt: Label 'G/L Account No.';
        PrepmtVATAmtLineVATAmtTextTxt: Label 'Prepayment VAT Amount';
        PageCaptionTxt: Label 'Sales - Confirmation';
        HdrDimCaptionTxt: Label 'Header dimensions';
        TaxRegLabelTxt: Label 'VAT Registration No.';

    trigger OnInitReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;
}