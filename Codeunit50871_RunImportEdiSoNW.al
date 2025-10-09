codeunit 50871 "Run Import EDI SO NW"
{
    trigger OnRun()
    var
        Xp: XmlPort "Import EDI Sales Order NW"; // xmlport 50019
        InS: InStream;
        FileName: Text;
    begin
        if not UploadIntoStream('Select EDI Sales Order (NW)', '', 'XML files (*.xml)|*.xml|All files (*.*)|*.*', FileName, InS) then
            exit;
        Xp.SetSource(InS);
        Xp.Import();
        Message('Imported %1', FileName);
    end;
}