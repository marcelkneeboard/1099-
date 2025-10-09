codeunit 50873 "Run Import Sales Order File"
{
    trigger OnRun()
    var
        Xp: XmlPort "Import Sales Order File"; // xmlport 50022
        InS: InStream;
        FileName: Text;
    begin
        if not UploadIntoStream('Select Sales Order file', '', 'XML files (*.xml)|*.xml|All files (*.*)|*.*', FileName, InS) then
            exit;
        Xp.SetSource(InS);
        Xp.Import();
        Message('Imported %1', FileName);
    end;
}