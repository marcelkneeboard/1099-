codeunit 54755 "EDI Management"
{
    // Minimal stubs used by the Purchase Order page actions.
    // No dependencies beyond standard "Purchase Header".

    procedure ImportEDI855Acknowledgement(DocumentNo: Code[20])
    var
        PurchHeader: Record "Purchase Header";
    begin
        if not PurchHeader.Get(PurchHeader."Document Type"::Order, DocumentNo) then
            Error('Purchase Order %1 not found.', DocumentNo);

        // TODO: replace with your 855 import logic (XMLports, parsing, etc.)
        Message('Stub: would import EDI 855 for PO %1', DocumentNo);
    end;

    procedure ImportEDI856ShipNoticeManifest(DocumentNo: Code[20])
    var
        PurchHeader: Record "Purchase Header";
    begin
        if not PurchHeader.Get(PurchHeader."Document Type"::Order, DocumentNo) then
            Error('Purchase Order %1 not found.', DocumentNo);

        // TODO: replace with your 856 import logic (XMLports, parsing, etc.)
        Message('Stub: would import EDI 856 for PO %1', DocumentNo);
    end;
}
