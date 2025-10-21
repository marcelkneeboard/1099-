codeunit 50019 "Upload EDI File SaaS"
{
    // Pick a file from the client and upload it to FTP (using your FTP Management (SaaS) codeunit)
    procedure UploadFromClient(BaseUrl: Text; Dir: Text; UserName: Text; Password: Text)
    var
        InStr: InStream;
        PickedFullName: Text;
        RemoteFileName: Text;
        FtpMgt: Codeunit "FTP Management (SaaS)";
    begin
        // Use the GLOBAL UploadIntoStream system function (no File Management codeunit)
        if not UploadIntoStream('Select EDI file to upload', '', 'Files (*.*)|*.*', PickedFullName, InStr) then
            exit;

        RemoteFileName := GetFileNameFromPath(PickedFullName);
        Dir := EnsureDirFormat(Dir);

        FtpMgt.FtpUploadStream(RemoveTrailingSlash(BaseUrl), UserName, Password, Dir, RemoteFileName, InStr);
        Message('Uploaded "%1" to %2%3', RemoteFileName, BaseUrl, Dir);
    end;

    // Upload a provided stream to FTP with a given remote name
    procedure UploadStream(BaseUrl: Text; Dir: Text; UserName: Text; Password: Text; RemoteFileName: Text; SourceStream: InStream)
    var
        FtpMgt: Codeunit "FTP Management (SaaS)";
    begin
        Dir := EnsureDirFormat(Dir);
        FtpMgt.FtpUploadStream(RemoveTrailingSlash(BaseUrl), UserName, Password, Dir, RemoteFileName, SourceStream);
        Message('Uploaded "%1" to %2%3', RemoteFileName, BaseUrl, Dir);
    end;

    // Convenience wrapper similar to your legacy signature
    // SiteAddress e.g. 'ftp://as2.interdata.us'
    // Dir         e.g. '/Upload/'
    // FileName    desired remote name; if empty we keep the picked file's name
    procedure UploadFtpFileSaaS(SiteAddress: Text; UserName: Text; Password: Text; FileName: Text; Dir: Text)
    var
        InStr: InStream;
        PickedFullName: Text;
        RemoteFileName: Text;
        BaseUrl: Text;
        FilterMask: Text;
    begin
        BaseUrl := RemoveTrailingSlash(SiteAddress);
        Dir := EnsureDirFormat(Dir);

        FilterMask := BuildFilterFromName(FileName);

        // GLOBAL UploadIntoStream again
        if not UploadIntoStream(SelectTitle(FileName), '', FilterMask, PickedFullName, InStr) then
            exit;

        if FileName <> '' then
            RemoteFileName := FileName
        else
            RemoteFileName := GetFileNameFromPath(PickedFullName);

        UploadStream(BaseUrl, Dir, UserName, Password, RemoteFileName, InStr);
    end;

    // ----------------- Helpers -----------------

    local procedure EnsureDirFormat(Value: Text): Text
    begin
        if (Value = '') then
            exit('/');

        if Value[1] <> '/' then
            Value := '/' + Value;

        if Value[StrLen(Value)] <> '/' then
            Value := Value + '/';

        exit(Value);
    end;

    local procedure RemoveTrailingSlash(Value: Text): Text
    begin
        if (Value <> '') and (Value[StrLen(Value)] = '/') then
            exit(CopyStr(Value, 1, StrLen(Value) - 1));
        exit(Value);
    end;

    local procedure GetFileNameFromPath(FullPath: Text): Text
    var
        i: Integer;
    begin
        // Works for both '\' and '/'
        for i := StrLen(FullPath) downto 1 do
            if (FullPath[i] = '\') or (FullPath[i] = '/') then
                exit(CopyStr(FullPath, i + 1, MaxStrLen(FullPath)));
        exit(FullPath);
    end;

    local procedure BuildFilterFromName(FileName: Text): Text
    var
        Ext: Text;
        DotPos: Integer;
    begin
        if FileName = '' then
            exit('Files (*.*)|*.*');

        DotPos := StrLen(FileName);
        while (DotPos > 0) and (FileName[DotPos] <> '.') do
            DotPos -= 1;

        if (DotPos > 0) and (DotPos < StrLen(FileName)) then begin
            Ext := CopyStr(FileName, DotPos, StrLen(FileName) - DotPos + 1); // ".xml" etc.
            exit(StrSubstNo('Files (*%1)|*%1', Ext));
        end;

        exit('Files (*.*)|*.*');
    end;

    local procedure SelectTitle(FileName: Text): Text
    begin
        if FileName = '' then
            exit('Select EDI file to upload');
        exit(StrSubstNo('Locate "%1"', FileName));
    end;
}