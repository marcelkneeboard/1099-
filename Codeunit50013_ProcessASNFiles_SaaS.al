codeunit 50013 "Process ASN Files (SaaS)"
{
    // Splits an uploaded ASN file into one TXT per PO number.
    // - No File/DotNet
    // - Uses global UploadIntoStream / DownloadFromStream
    // - PO = text between first and last '|' in first 20 chars of each line

    var
        InputFileName: Text;
        BaseNameNoExt: Text;

        InS: InStream;

        // active PO buffer
        OutBlob: Codeunit "Temp Blob";
        OutS: OutStream;
        HasOpenOutput: Boolean;
        CurrentPO: Text;

    trigger OnRun()
    begin
        if not UploadIntoStream('Open File', '', 'Files (*.*)|*.*', InputFileName, InS) then
            exit;

        BaseNameNoExt := GetBaseNameWithoutExtension(InputFileName);

        ProcessLines(InS);

        if HasOpenOutput then
            DownloadCurrentPO();
    end;

    local procedure ProcessLines(Source: InStream)
    var
        Line: Text;
        LinePO: Text;
    begin
        while not Source.EOS do begin
            Source.ReadText(Line);
            LinePO := ExtractPONumber(Line);

            if (CurrentPO <> '') and (LinePO <> CurrentPO) then begin
                DownloadCurrentPO();
                ResetCurrentOutput();
            end;

            if not HasOpenOutput then
                StartNewPO(LinePO);

            OutS.WriteText(Line);
        end;
    end;

    // ----------------------- PO Output Lifecycle -----------------------

    local procedure StartNewPO(NewPO: Text)
    begin
        CurrentPO := NewPO;
        OutBlob.CreateOutStream(OutS);
        HasOpenOutput := true;
    end;

    local procedure DownloadCurrentPO()
    var
        SaveName: Text;
        TmpIn: InStream;
        ToFile: Text; // required by DownloadFromStream(...)
    begin
        if not HasOpenOutput then
            exit;

        if CurrentPO <> '' then
            SaveName := StrSubstNo('%1_%2.txt', BaseNameNoExt, CurrentPO)
        else
            SaveName := StrSubstNo('%1_%2.txt', BaseNameNoExt, 'UNKNOWN');

        OutBlob.CreateInStream(TmpIn);

        // Signature: DownloadFromStream(InStream, DialogTitle, InitialDir, DefaultFileName, var ToFile)
        DownloadFromStream(TmpIn, '', '', SaveName, ToFile);
    end;

    local procedure ResetCurrentOutput()
    begin
        Clear(OutBlob);
        Clear(OutS);
        HasOpenOutput := false;
        CurrentPO := '';
    end;

    // ------------------------ Parsing Helpers -------------------------

    local procedure ExtractPONumber(L: Text): Text
    var
        FirstBarPos: Integer;
        LastBarPos: Integer;
        i: Integer;
        MaxScan: Integer;
    begin
        FirstBarPos := 0;
        LastBarPos := 0;
        MaxScan := Min(20, StrLen(L));

        for i := 1 to MaxScan do begin
            if (L[i] = '|') and (FirstBarPos = 0) then
                FirstBarPos := i;
            if (L[i] = '|') then
                LastBarPos := i;
        end;

        if (FirstBarPos > 0) and (LastBarPos > FirstBarPos) then
            exit(CopyStr(L, FirstBarPos + 1, LastBarPos - FirstBarPos - 1))
        else
            exit('');
    end;

    local procedure GetBaseNameWithoutExtension(FileNameOnly: Text): Text
    var
        DotPos: Integer;
    begin
        // UploadIntoStream returns just a file name (no path)
        DotPos := StrLen(FileNameOnly);
        while (DotPos > 0) and (FileNameOnly[DotPos] <> '.') do
            DotPos -= 1;

        if DotPos > 0 then
            exit(CopyStr(FileNameOnly, 1, DotPos - 1))
        else
            exit(FileNameOnly);
    end;

    local procedure Min(a: Integer; b: Integer): Integer
    begin
        if a < b then
            exit(a);
        exit(b);
    end;
}