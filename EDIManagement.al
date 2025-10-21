codeunit 50020 "EDI Management" //50020
{
    procedure ImportEDI855Acknowledgement(DocumentNo: Code[20])
    var
        PurchHeader: Record "Purchase Header";
        InS: InStream;
        FileName: Text;
        AckXml: XmlPort "EDI 855 Acknowledgement";
    begin
        // Make sure the PO exists
        if not PurchHeader.Get(PurchHeader."Document Type"::Order, DocumentNo) then
            Error('Purchase Order %1 not found.', DocumentNo);

        // Ask user to pick the partner’s 855 XML file
        UploadIntoStream('Select EDI 855 file', '', '', FileName, InS);

        // Bind the PO context so the XMLport can validate PONumber and update header/lines
        AckXml.SetPurchaseHeader(PurchHeader);

        // Feed the stream and run the import
        AckXml.SetSource(InS);
        AckXml.Run();

        Message('EDI 855 import completed for PO %1.', DocumentNo);
    end;

    procedure ImportEDI856ShipNoticeManifest(DocumentNo: Code[20])
    var
        PurchHeader: Record "Purchase Header";
        InS: InStream;
        FileName: Text;
        x856: XmlPort "EDI 856 Ship Notice";
    begin
        if not PurchHeader.Get(PurchHeader."Document Type"::Order, DocumentNo) then
            Error('Purchase Order %1 not found.', DocumentNo);

        if not UploadIntoStream('Select EDI 856 (XML) to import', '', 'XML files (*.xml)|*.xml|All files (*.*)|*.*', FileName, InS) then
            exit;

        x856.SetExpectedPONo(DocumentNo);
        x856.SetSource(InS);
        x856.Import();

        Message('EDI 856 import completed for PO %1.', DocumentNo);
    end;
}