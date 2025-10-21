xmlport 50075 "Temp - Fix Salesperson Code"
{
    Caption = 'Temp - Fix Salesperson Code';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // <SalesPersonCodeFix>
        textelement(SalesPersonCodeFix)
        {
            // Iterator (dummy) using Integer
            tableelement(Integer; Integer)
            {
                AutoSave = false;

                // <DocumentNo>SO-12345</DocumentNo>
                textelement(DocumentNo) { }

                // <Salesperson>MK</Salesperson>   -- Salesperson/Purchaser Code
                textelement(Salesperson) { }

                trigger OnAfterGetRecord()
                begin
                    if (DocumentNo = '') or (Salesperson = '') then
                        exit;

                    FixSalespersonOnSalesHeader(DocumentNo, Salesperson);
                end;
            }
        }
    }

    requestpage { }

    // ===== Helpers =====

    local procedure FixSalespersonOnSalesHeader(DocNo: Code[20]; SpCode: Code[20])
    var
        SalesHdr: Record "Sales Header";
        SP: Record "Salesperson/Purchaser";
        Found: Boolean;
    begin
        // Validate salesperson exists
        if not SP.Get(SpCode) then
            Error('Salesperson/Purchaser code %1 not found.', SpCode);

        // Find any Sales Header (any document type) with this No.
        SalesHdr.Reset();
        SalesHdr.SetRange("No.", DocNo);
        Found := SalesHdr.FindFirst();

        if not Found then
            Error('Sales Header with No. %1 not found (any Document Type).', DocNo);

        // Update value safely
        SalesHdr.Validate("Salesperson Code", SpCode);
        SalesHdr.Modify(true);
    end;
}
