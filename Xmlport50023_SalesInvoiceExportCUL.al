xmlport 50023 "Sales Invoice Export CUL_" //50023
{
    Caption = 'Sales Invoice Export CUL_';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(SalesInvoiceHeader; "Sales Invoice Header")
            {
                XmlName = 'SalesInvoiceHeader';
                // RequestFilterFields = "No.", "Posting Date";

                // ---- EDI header (from request page) ----
                textelement(EDIID) { trigger OnBeforePassVariable() begin EDIID := RP_EDIID; end; }
                textelement(EDIQualifier) { trigger OnBeforePassVariable() begin EDIQualifier := RP_EDIQualifier; end; }
                textelement(EDIGroupID) { trigger OnBeforePassVariable() begin EDIGroupID := RP_EDIGroupID; end; }

                // ---- Header fields ----
                fieldelement(InvoiceNumber; SalesInvoiceHeader."No.") { XmlName = 'InvoiceNumber'; }
                fieldelement(InvoiceDate; SalesInvoiceHeader."Posting Date") { XmlName = 'InvoiceDate'; }

                // Remit-to (from request page)
                textelement(RemitToName) { trigger OnBeforePassVariable() begin RemitToName := RP_RemitToName; end; }
                textelement(RemitToAddr) { trigger OnBeforePassVariable() begin RemitToAddr := RP_RemitToAddr; end; }
                textelement(RemitToCity) { trigger OnBeforePassVariable() begin RemitToCity := RP_RemitToCity; end; }
                textelement(RemitToState) { trigger OnBeforePassVariable() begin RemitToState := RP_RemitToState; end; }
                textelement(RemitToZipCode) { trigger OnBeforePassVariable() begin RemitToZipCode := RP_RemitToZip; end; }
                textelement(RemitToCountry) { trigger OnBeforePassVariable() begin RemitToCountry := RP_RemitToCountry; end; }

                fieldelement(BilltoCustomerID; SalesInvoiceHeader."Bill-to Customer No.") { XmlName = 'BilltoCustomerID'; }
                fieldelement(BilltoName; SalesInvoiceHeader."Bill-to Name") { XmlName = 'BilltoName'; }
                fieldelement(BilltoName2; SalesInvoiceHeader."Bill-to Name 2") { XmlName = 'BilltoName2'; }
                fieldelement(BilltoAddr; SalesInvoiceHeader."Bill-to Address") { XmlName = 'BilltoAddr'; }
                fieldelement(BilltoAddr2; SalesInvoiceHeader."Bill-to Address 2") { XmlName = 'BilltoAddr2'; }
                fieldelement(BilltoCity; SalesInvoiceHeader."Bill-to City") { XmlName = 'BilltoCity'; }
                textelement(BilltoState) { trigger OnBeforePassVariable() begin BilltoState := SalesInvoiceHeader."Bill-to County"; end; }
                fieldelement(BilltoZipCode; SalesInvoiceHeader."Bill-to Post Code") { XmlName = 'BilltoZipCode'; }
                textelement(BilltoCountry) { trigger OnBeforePassVariable() begin BilltoCountry := SalesInvoiceHeader."Bill-to Country/Region Code"; end; }

                fieldelement(ShiptoName; SalesInvoiceHeader."Ship-to Name") { XmlName = 'ShiptoName'; }
                textelement(ShiptoName2) { trigger OnBeforePassVariable() begin ShiptoName2 := SalesInvoiceHeader."Ship-to Name 2"; end; }
                fieldelement(ShiptoAddr; SalesInvoiceHeader."Ship-to Address") { XmlName = 'ShiptoAddr'; }
                fieldelement(ShiptoAddr2; SalesInvoiceHeader."Ship-to Address 2") { XmlName = 'ShiptoAddr2'; }
                fieldelement(ShiptoCity; SalesInvoiceHeader."Ship-to City") { XmlName = 'ShiptoCity'; }
                fieldelement(ShiptoState; SalesInvoiceHeader."Ship-to County") { XmlName = 'ShiptoState'; }
                fieldelement(ShiptoZipCode; SalesInvoiceHeader."Ship-to Post Code") { XmlName = 'ShiptoZipCode'; }
                textelement(ShiptoCountry) { trigger OnBeforePassVariable() begin ShiptoCountry := SalesInvoiceHeader."Ship-to Country/Region Code"; end; }

                textelement(TaxIdent) { trigger OnBeforePassVariable() begin TaxIdent := RP_TaxIdent; end; }
                fieldelement(INCOTERMS; SalesInvoiceHeader.INCOTERMS) { XmlName = 'INCOTERMS'; }
                fieldelement(ShipVia; SalesInvoiceHeader."Shipment Method Code") { XmlName = 'ShipVia'; }
                fieldelement(DeliveryDate; SalesInvoiceHeader."Shipment Date") { XmlName = 'DeliveryDate'; }
                textelement(PaymentTerm) { trigger OnBeforePassVariable() begin PaymentTerm := RP_PaymentTerm; end; }
                fieldelement(DueDate; SalesInvoiceHeader."Due Date") { XmlName = 'DueDate'; }
                fieldelement(DiscountDueDate; SalesInvoiceHeader."Pmt. Discount Date") { XmlName = 'DiscountDueDate'; }
                fieldelement(OurOrder; SalesInvoiceHeader."Order No.") { XmlName = 'OurOrder'; }

                textelement(CSR) { trigger OnBeforePassVariable() begin CSR := RP_CSR; end; }
                fieldelement(Container; SalesInvoiceHeader."Container No.") { XmlName = 'Container'; }
                fieldelement(SealNo; SalesInvoiceHeader."Seal No.") { XmlName = 'SealNo'; }
                fieldelement(Temp; SalesInvoiceHeader."Temp Recorder No.") { XmlName = 'Temp'; }
                fieldelement(CustomerID; SalesInvoiceHeader."Sell-to Customer No.") { XmlName = 'CustomerID'; }
                fieldelement(PONumber; SalesInvoiceHeader."External Document No.") { XmlName = 'PONumber'; }
                fieldelement(PODate; SalesInvoiceHeader."Order Date") { XmlName = 'PODate'; }

                // -------- Allowance (discount) lines --------
                tableelement(Allowance; "Sales Invoice Line")
                {
                    XmlName = 'Allowance';
                    LinkTable = SalesInvoiceHeader;
                    LinkFields = "Document No." = FIELD("No.");
                    SourceTableView = where("Line Discount Amount" = filter(<> 0));

                    textelement(Code) { trigger OnBeforePassVariable() begin Code := RP_AllowanceCode; end; }
                    textelement(Type) { trigger OnBeforePassVariable() begin Type := RP_AllowanceType; end; }
                    textelement(Description) { trigger OnBeforePassVariable() begin Description := CopyStr(Allowance.Description, 1, 250); end; }
                    textelement(Amount) { trigger OnBeforePassVariable() begin Amount := FormatDecimal(-Allowance."Line Discount Amount"); end; }
                }

                // -------- Sales lines --------
                tableelement(SalesInvLine; "Sales Invoice Line")
                {
                    XmlName = 'SalesInvLine';
                    LinkTable = SalesInvoiceHeader;
                    LinkFields = "Document No." = FIELD("No.");

                    textelement(PSMItemNo) { }

                    // VendorItemNo from the posted line's No.
                    fieldelement(VendorItemNo; SalesInvLine."No.") { XmlName = 'VendorItemNo'; }

                    // SellUPC from Item Reference (Bar Code)
                    textelement(SellUPC)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            SellUPC := GetFirstBarcode(SalesInvLine."No.");
                        end;
                    }

                    fieldelement(Brand; SalesInvLine.Brand) { XmlName = 'Brand'; }
                    fieldelement(Description; SalesInvLine.Description) { XmlName = 'Description'; }

                    // Optional extra nodes as text (blank unless you want to derive)
                    textelement(PackSize) { trigger OnBeforePassVariable() begin PackSize := ''; end; }
                    textelement(NetWeight) { trigger OnBeforePassVariable() begin NetWeight := ''; end; }
                    textelement(GrossWeight) { trigger OnBeforePassVariable() begin GrossWeight := ''; end; }
                    textelement(Pallets) { trigger OnBeforePassVariable() begin Pallets := ''; end; }
                    textelement(Cubic) { trigger OnBeforePassVariable() begin Cubic := ''; end; }

                    // Quantity as text
                    textelement(Qty)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Qty := FormatDecimal(SalesInvLine.Quantity);
                        end;
                    }

                    fieldelement(UOM; SalesInvLine."Unit of Measure") { XmlName = 'UOM'; }

                    // UnitPrice as text
                    textelement(UnitPrice)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if SalesInvLine."Unit Price" <> 0 then
                                UnitPrice := FormatDecimal(SalesInvLine."Unit Price")
                            else
                                if SalesInvLine.Quantity <> 0 then
                                    UnitPrice := FormatDecimal(SalesInvLine."Line Amount" / SalesInvLine.Quantity)
                                else
                                    UnitPrice := '0';
                        end;
                    }

                    // Total as text
                    textelement(Total)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Total := FormatDecimal(SalesInvLine."Line Amount");
                        end;
                    }

                    // LineNo as text
                    textelement(LineNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            LineNo := Format(SalesInvLine."Line No.");
                        end;
                    }
                }

                // -------- Header totals --------
                textelement(InvoiceTotal) { trigger OnBeforePassVariable() begin InvoiceTotal := FormatDecimal(SalesInvoiceHeader.Amount); end; }
                textelement(GrossInvAmt) { trigger OnBeforePassVariable() begin GrossInvAmt := FormatDecimal(SalesInvoiceHeader."Amount Including VAT"); end; }
                textelement(TotalInvAmt) { trigger OnBeforePassVariable() begin TotalInvAmt := FormatDecimal(SalesInvoiceHeader."Amount Including VAT"); end; }
            }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(EDI)
                {
                    field(RP_EDIID; RP_EDIID) { ApplicationArea = All; Caption = 'EDIID'; }
                    field(RP_EDIQualifier; RP_EDIQualifier) { ApplicationArea = All; Caption = 'EDI Qualifier'; }
                    field(RP_EDIGroupID; RP_EDIGroupID) { ApplicationArea = All; Caption = 'EDI Group ID'; }
                    field(RP_TaxIdent; RP_TaxIdent) { ApplicationArea = All; Caption = 'Tax Ident'; }
                    field(RP_PaymentTerm; RP_PaymentTerm) { ApplicationArea = All; Caption = 'Payment Term (text)'; }
                }
                group(RemitTo)
                {
                    field(RP_RemitToName; RP_RemitToName) { ApplicationArea = All; Caption = 'Remit To Name'; }
                    field(RP_RemitToAddr; RP_RemitToAddr) { ApplicationArea = All; Caption = 'Remit To Address'; }
                    field(RP_RemitToCity; RP_RemitToCity) { ApplicationArea = All; Caption = 'Remit To City'; }
                    field(RP_RemitToState; RP_RemitToState) { ApplicationArea = All; Caption = 'Remit To State'; }
                    field(RP_RemitToZip; RP_RemitToZip) { ApplicationArea = All; Caption = 'Remit To Zip'; }
                    field(RP_RemitToCountry; RP_RemitToCountry) { ApplicationArea = All; Caption = 'Remit To Country'; }
                }
                group(Options)
                {
                    field(RP_CSR; RP_CSR) { ApplicationArea = All; Caption = 'CSR'; }
                    field(RP_AllowanceCode; RP_AllowanceCode) { ApplicationArea = All; Caption = 'Allowance Code'; }
                    field(RP_AllowanceType; RP_AllowanceType) { ApplicationArea = All; Caption = 'Allowance Type'; }
                }
            }
        }
    }

    var
        // Request page inputs
        RP_EDIID: Text[50];
        RP_EDIQualifier: Text[50];
        RP_EDIGroupID: Text[50];
        RP_TaxIdent: Text[50];
        RP_PaymentTerm: Text[50];
        RP_RemitToName: Text[100];
        RP_RemitToAddr: Text[100];
        RP_RemitToCity: Text[50];
        RP_RemitToState: Text[30];
        RP_RemitToZip: Text[20];
        RP_RemitToCountry: Text[30];
        RP_CSR: Text[50];
        RP_AllowanceCode: Text[20];
        RP_AllowanceType: Text[20];

    local procedure FormatDecimal(Value: Decimal): Text
    begin
        exit(Format(Value, 0, 9)); // plain format
    end;

    local procedure GetFirstBarcode(ItemNo: Code[20]) BarCodeTxt: Text
    var
        ItemRef: Record "Item Reference";
    begin
        if ItemNo = '' then
            exit('');
        ItemRef.SetRange("Item No.", ItemNo);
        ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::"Bar Code");
        if ItemRef.FindFirst() then
            exit(ItemRef."Reference No.");
        exit('');
    end;
}