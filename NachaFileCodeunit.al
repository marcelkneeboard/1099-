codeunit 50001 "CIBC  Export"
{
    SingleInstance = false;

    procedure ExportFromPaymentJournal(var GenJnlLine: Record "Gen. Journal Line")
    var
        JnlLines: Record "Gen. Journal Line";
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;
        CompanyInfo: Record "Company Information";
        FileName: Text;
        WorkDt: Date;
        EntryCount: Integer;
        BatchCount: Integer;
        TotalDebit: Decimal;
        TotalCredit: Decimal;
        EntryHash: Decimal;
        TraceCounter: Integer;
        TextEnc: TextEncoding;
    begin
        WorkDt := WorkDate;
        CompanyInfo.Get;

        // Filter to current batch
        JnlLines.Reset();
        JnlLines.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
        JnlLines.SetRange("Journal Batch Name", GenJnlLine."Journal Batch Name");
        JnlLines.SetFilter(Amount, '<>0');

        // Ignore any lines where Check Printed = Yes (these are for paper checks)
        JnlLines.SetRange("Check Printed", false);

        // Read-only: FindSet(false,false) so no triggers / modifies
        if not JnlLines.FindSet(false, false) then
            Error('No non-zero lines found in this Payment Journal batch for  export.');

        // Init constants from CIBC spec
        InitConstants;

        RecordCount := 0;
        EntryCount := 0;
        BatchCount := 1;
        TotalDebit := 0;
        TotalCredit := 0;
        EntryHash := 0;
        TraceCounter := 1;

        TextEnc := TextEncoding::MSDos; // ANSI per CIBC specs

        TempBlob.CreateOutStream(OutStr, TextEnc);

        // FILE HEADER (1)
        WriteFileHeader(OutStr, CompanyInfo, WorkDt);
        // BATCH HEADER (5)
        WriteBatchHeader(OutStr, CompanyInfo, WorkDt, BatchCount);

        // ENTRY DETAIL RECORDS (6)
        repeat
            WriteEntryDetail(OutStr, JnlLines, TraceCounter, EntryHash, TotalDebit, TotalCredit);
            EntryCount += 1;
            TraceCounter += 1;
        until JnlLines.Next() = 0;

        // BATCH CONTROL (8)
        WriteBatchControl(
          OutStr, EntryCount, EntryHash, TotalDebit, TotalCredit, BatchCount);

        // FILE CONTROL (9) + filler rows to make block size of 10
        WriteFileControl(
          OutStr, BatchCount, EntryCount, EntryHash, TotalDebit, TotalCredit);

        // Download file to user
        TempBlob.CreateInStream(InStr, TextEnc);
        FileName := 'CIBC__' + Format(WorkDt, 0, '<Year4><Month,2><Day,2>') + '.txt';
        DownloadFromStream(InStr, '', '', '', FileName);
    end;

    // -------------------------------------------------------------------------
    // CONSTANTS / STATE
    // -------------------------------------------------------------------------
    var
        ACHCompanyId: Text[10];
        ServiceClassCode: Text[3];
        SECCode: Text[3];
        OriginatingDFIId: Text[8];
        ImmediateDestination: Text[10];
        ImmediateDestinationName: Text[23];
        FileIdModifier: Text[1];
        RecordCount: Integer; // total records written so far in file (all types)

        // NEW: line break for NACHA records (CRLF)
        CRLF: Text[2];

    local procedure InitConstants()
    begin
        // NEW: windows-style newline expected by most NACHA consumers/editors
        CRLF := '\r\n';

        // >>> TODO: Put your real CIBC-assigned ACH Company ID here (10 digits)
        ACHCompanyId := '0000000000';

        // 220 = Credits only (per CIBC spec)
        ServiceClassCode := '220';

        // PPD (individuals) or CCD (corporates). Change if needed.
        SECCode := 'CCD';

        // First 8 digits of CIBC ABA (from spec)
        OriginatingDFIId := '07100648';

        // File header immediate destination (0 + ABA)
        ImmediateDestination := '0071006486';

        ImmediateDestinationName := PadRight('CIBC BANK USA', 23);

        // For now always 'A'. If you create multiple files per day, you can bump this.
        FileIdModifier := 'A';
    end;

    // -------------------------------------------------------------------------
    // WRITERS
    // -------------------------------------------------------------------------

    // NEW: Write a 94-char record + CRLF
    local procedure WriteLine(var OutStr: OutStream; Line: Text)
    begin
        OutStr.WriteText(Line + CRLF);
    end;

    local procedure WriteFileHeader(var OutStr: OutStream; CompanyInfo: Record "Company Information"; FileDate: Date)
    var
        Line: Text[200];
        FileDateTxt: Text[6];
        FileTimeTxt: Text[4];
        ImmediateOriginName: Text[23];
    begin
        FileDateTxt := Format(FileDate, 0, '<Year,2><Month,2><Day,2>');
        FileTimeTxt := Format(Time, 0, '<Hours24,2><Minutes,2>');
        ImmediateOriginName := PadRight(CopyStr(CompanyInfo.Name, 1, 23), 23);

        Line :=
          '1' +                           // Record Type Code
          '01' +                          // Priority Code
          ImmediateDestination +          // Immediate Destination (10)
          ACHCompanyId +                  // Immediate Origin (10)
          FileDateTxt +                   // File Creation Date (YYMMDD)
          FileTimeTxt +                   // File Creation Time (HHMM)
          FileIdModifier +                // File ID Modifier
          '094' +                         // Record Size
          '10' +                          // Blocking Factor
          '1' +                           // Format Code
          ImmediateDestinationName +      // Immediate Destination Name (23)
          ImmediateOriginName +           // Immediate Origin Name (23)
          PadRight('', 8);                // Reference Code

        Line := EnsureLength(Line, 94);
        WriteLine(OutStr, Line); // CHANGED
        IncRecordCount;
    end;

    local procedure WriteBatchHeader(var OutStr: OutStream; CompanyInfo: Record "Company Information"; EffDate: Date; BatchNumber: Integer)
    var
        Line: Text[200];
        EffDateTxt: Text[6];
        CompanyNameTxt: Text[16];
        EntryDesc: Text[10];
    begin
        EffDateTxt := Format(EffDate, 0, '<Year,2><Month,2><Day,2>');
        CompanyNameTxt := PadRight(CopyStr(CompanyInfo.Name, 1, 16), 16);
        EntryDesc := PadRight('PAYMENTS', 10);

        Line :=
          '5' +                           // Record Type Code
          ServiceClassCode +              // Service Class Code
          CompanyNameTxt +                // Company Name (16)
          PadRight('', 20) +              // Company Discretionary Data
          ACHCompanyId +                  // Company ID (10)
          SECCode +                       // Standard Entry Class Code (3)
          EntryDesc +                     // Company Entry Description (10)
          PadRight('', 6) +               // Company Descriptive Date
          EffDateTxt +                    // Effective Entry Date
          PadRight('', 3) +               // Settlement Date (blank)
          '1' +                           // Originator Status Code
          OriginatingDFIId +              // Originating DFI ID (8)
          FormatInteger(BatchNumber, 7);  // Batch Number

        Line := EnsureLength(Line, 94);
        WriteLine(OutStr, Line); // CHANGED
        IncRecordCount;
    end;

    local procedure WriteEntryDetail(var OutStr: OutStream; GenJnlLine: Record "Gen. Journal Line"; TraceNo: Integer; var EntryHash: Decimal; var TotalDebit: Decimal; var TotalCredit: Decimal)
    var
        Line: Text[200];
        RoutingNo: Text[9];
        Routing8: Text[8];
        CheckDigit: Text[1];
        AccountNo: Text[17];
        ReceiverName: Text[22];
        IndividualId: Text[15];
        AmountCents: Decimal;
        AmountTxt: Text[10];
        TraceTxt: Text[15];
        TransCode: Text[2];
        AmtAbs: Decimal;
    begin
        // --- Get payee bank info (Vendor + Vendor Bank Account) ---
        GetReceiverBankInfo(GenJnlLine, RoutingNo, AccountNo, ReceiverName);

        if StrLen(RoutingNo) <> 9 then
            Error('Routing number must be 9 digits for line %1.', GenJnlLine."Line No.");

        Routing8 := CopyStr(RoutingNo, 1, 8);
        CheckDigit := CopyStr(RoutingNo, 9, 1);

        // Transaction Code: we assume credits to checking (22)
        TransCode := '22';

        // Amount:  expects positive cents, 10 digits, 2 implied decimals
        AmtAbs := Abs(GenJnlLine.Amount);
        AmountCents := Round(AmtAbs * 100, 1, '=');
        AmountTxt := FormatInteger(AmountCents, 10);

        // Credit vs debit totals (we assume >0 = credit to receiver)
        TotalCredit += AmtAbs;

        // Entry hash: sum of all routing8 as integer, keep as decimal, trim later
        EntryHash += GetNumericValue(Routing8);

        IndividualId := PadRight(CopyStr(GenJnlLine."External Document No.", 1, 15), 15);
        if IndividualId = PadRight('', 15) then
            IndividualId := PadRight(CopyStr(GenJnlLine."Document No.", 1, 15), 15);

        ReceiverName := PadRight(ReceiverName, 22);
        AccountNo := PadRight(AccountNo, 17);

        TraceTxt := OriginatingDFIId + FormatInteger(TraceNo, 7);

        Line :=
          '6' +                           // Record Type Code
          TransCode +                     // Transaction Code
          Routing8 +                      // Receiving DFI Identification
          CheckDigit +                    // Check Digit
          AccountNo +                     // DFI Account Number
          AmountTxt +                     // Amount
          IndividualId +                  // Individual Identification Number
          ReceiverName +                  // Individual / Company Name
          PadRight('', 2) +               // Discretionary Data
          '0' +                           // Addenda Record Indicator (0 = none)
          TraceTxt;                       // Trace Number

        Line := EnsureLength(Line, 94);
        WriteLine(OutStr, Line); // CHANGED
        IncRecordCount;
    end;

    local procedure WriteBatchControl(var OutStr: OutStream; EntryCount: Integer; EntryHash: Decimal; TotalDebit: Decimal; TotalCredit: Decimal; BatchNumber: Integer)
    var
        Line: Text[200];
        EntryAddendaCountTxt: Text[6];
        HashTxt: Text[10];
        TotalDebitTxt: Text[12];
        TotalCreditTxt: Text[12];
    begin
        EntryAddendaCountTxt := FormatInteger(EntryCount, 6);
        HashTxt := FormatNumericField(EntryHash, 10);
        TotalDebitTxt := FormatAmountField(TotalDebit, 12);
        TotalCreditTxt := FormatAmountField(TotalCredit, 12);

        Line :=
          '8' +                           // Record Type Code
          ServiceClassCode +              // Service Class Code
          EntryAddendaCountTxt +          // Entry/Addenda Count
          HashTxt +                       // Entry Hash
          TotalDebitTxt +                 // Total Debit Entry Dollar Amount
          TotalCreditTxt +                // Total Credit Entry Dollar Amount
          ACHCompanyId +                  // Company ID
          PadRight('', 19) +              // Message Authentication Code
          PadRight('', 6) +               // Reserved
          OriginatingDFIId +              // Originating DFI ID
          FormatInteger(BatchNumber, 7);  // Batch Number

        Line := EnsureLength(Line, 94);
        WriteLine(OutStr, Line); // CHANGED
        IncRecordCount;
    end;

    local procedure WriteFileControl(var OutStr: OutStream; BatchCount: Integer; EntryCount: Integer; EntryHash: Decimal; TotalDebit: Decimal; TotalCredit: Decimal)
    var
        Line: Text[200];
        BatchCountTxt: Text[6];
        BlockCountTxt: Text[6];
        EntryAddendaCountTxt: Text[8];
        HashTxt: Text[10];
        TotalDebitTxt: Text[12];
        TotalCreditTxt: Text[12];
        TotalRecordsAfterFile: Integer;
        FillerNeeded: Integer;
        I: Integer;
        FillerLine: Text[94];
    begin
        // Determine block count and how many filler rows of 9s we will need.
        TotalRecordsAfterFile := RecordCount + 1; // including this 9 record
        if (TotalRecordsAfterFile mod 10) = 0 then
            FillerNeeded := 0
        else
            FillerNeeded := 10 - (TotalRecordsAfterFile mod 10);

        BatchCountTxt := FormatInteger(BatchCount, 6);
        BlockCountTxt := FormatInteger((TotalRecordsAfterFile + FillerNeeded) div 10, 6);
        EntryAddendaCountTxt := FormatInteger(EntryCount, 8);
        HashTxt := FormatNumericField(EntryHash, 10);
        TotalDebitTxt := FormatAmountField(TotalDebit, 12);
        TotalCreditTxt := FormatAmountField(TotalCredit, 12);

        Line :=
          '9' +                           // Record Type Code
          BatchCountTxt +                 // Batch Count
          BlockCountTxt +                 // Block Count
          EntryAddendaCountTxt +          // Entry/Addenda Count
          HashTxt +                       // Entry Hash
          TotalDebitTxt +                 // Total Debit
          TotalCreditTxt +                // Total Credit
          PadRight('', 39);               // Reserved

        Line := EnsureLength(Line, 94);
        WriteLine(OutStr, Line); // CHANGED
        IncRecordCount;

        // 9-filler lines (all 9s) to pad to multiple of 10 records
        if FillerNeeded > 0 then begin
            FillerLine := StringFill('9', 94);
            for I := 1 to FillerNeeded do begin
                WriteLine(OutStr, FillerLine); // CHANGED
                IncRecordCount;
            end;
        end;
    end;

    // -------------------------------------------------------------------------
    // DATA MAPPING – receiver bank info from Vendor & Vendor Bank Account
    // -------------------------------------------------------------------------
    local procedure GetReceiverBankInfo(GenJnlLine: Record "Gen. Journal Line"; var RoutingNo: Text[9]; var AccountNo: Text[17]; var ReceiverName: Text[22])
    var
        Vendor: Record Vendor;
        VendorBankAcc: Record "Vendor Bank Account";
    begin
        if GenJnlLine."Account Type" <> GenJnlLine."Account Type"::Vendor then
            Error('Only vendor payments are supported in this version. Line %1.', GenJnlLine."Line No.");

        Vendor.Get(GenJnlLine."Account No.");

        if (GenJnlLine."Recipient Bank Account" = '') or
           not VendorBankAcc.Get(Vendor."No.", GenJnlLine."Recipient Bank Account")
        then
            Error(
              'Vendor bank account is missing for vendor %1, line %2.',
              Vendor."No.", GenJnlLine."Line No.");

        // >>> TODO: Adjust these two fields to whatever you actually use
        // for ABA routing and bank account number on Vendor Bank Account.
        RoutingNo := DelChr(VendorBankAcc."Bank Branch No.", '=', ' ');
        AccountNo := DelChr(VendorBankAcc."Bank Account No.", '=', ' ');

        ReceiverName := CopyStr(Vendor.Name, 1, 22);
    end;

    // -------------------------------------------------------------------------
    // HELPERS
    // -------------------------------------------------------------------------
    local procedure PadRight(Value: Text; Length: Integer): Text
    var
        Result: Text[250];
    begin
        Result := Value;
        while StrLen(Result) < Length do
            Result += ' ';
        if StrLen(Result) > Length then
            exit(CopyStr(Result, 1, Length));
        exit(Result);
    end;

    local procedure FormatInteger(Value: Decimal; Length: Integer): Text
    var
        Txt: Text[50];
    begin
        // <Integer> format ignores decimals and prints integer part only
        Txt := Format(Value, 0, '<Integer>');
        Txt := DelChr(Txt, '=', ' ');
        while StrLen(Txt) < Length do
            Txt := '0' + Txt;
        if StrLen(Txt) > Length then
            exit(CopyStr(Txt, StrLen(Txt) - Length + 1, Length));
        exit(Txt);
    end;

    local procedure FormatNumericField(Value: Decimal; Length: Integer): Text
    var
        Txt: Text[50];
    begin
        Txt := Format(Round(Value, 1, '='), 0, '<Integer>');
        Txt := DelChr(Txt, '=', ' ');
        while StrLen(Txt) < Length do
            Txt := '0' + Txt;
        if StrLen(Txt) > Length then
            exit(CopyStr(Txt, StrLen(Txt) - Length + 1, Length));
        exit(Txt);
    end;

    local procedure FormatAmountField(Amount: Decimal; Length: Integer): Text
    var
        Cents: Decimal;
    begin
        Cents := Round(Abs(Amount) * 100, 1, '=');
        exit(FormatNumericField(Cents, Length));
    end;

    local procedure EnsureLength(Value: Text; Length: Integer): Text
    begin
        if StrLen(Value) < Length then
            exit(PadRight(Value, Length));
        if StrLen(Value) > Length then
            exit(CopyStr(Value, 1, Length));
        exit(Value);
    end;

    local procedure IncRecordCount()
    begin
        RecordCount += 1;
    end;

    local procedure GetNumericValue(ValueTxt: Text): Decimal
    var
        CleanTxt: Text[50];
        D: Decimal;
    begin
        CleanTxt := DelChr(ValueTxt, '=', ' ');
        if not Evaluate(D, CleanTxt) then
            exit(0);
        exit(D);
    end;

    local procedure StringFill(Char: Text[1]; Count: Integer): Text[250]
    var
        I: Integer;
        Result: Text[250];
    begin
        for I := 1 to Count do
            Result += Char;
        exit(Result);
    end;
}