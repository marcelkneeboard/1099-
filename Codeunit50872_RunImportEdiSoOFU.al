codeunit 50872 "Run Import EDI SO OFU"
{
    trigger OnRun()
    var
        Xp: XmlPort "Import EDI Sales Order OFU"; // xmlport 50021
        InS: InStream;
        FileName: Text;
    begin
        if not UploadIntoStream('Select EDI Sales Order (OFU)', '', 'XML files (*.xml)|*.xml|All files (*.*)|*.*', FileName, InS) then
            exit;
        Xp.SetSource(InS);
        Xp.Import();
        Message('Imported %1', FileName);
    end;
}