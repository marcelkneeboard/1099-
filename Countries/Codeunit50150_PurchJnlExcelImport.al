codeunit 50150 "Purch. Journal Excel Import"
{
    procedure ImportIntoJournal(JournalTemplateName: Code[10]; JournalBatchName: Code[10])
    var
        InS: InStream;
        FileName: Text;
        SheetName: Text;
        ExcelBuf: Record "Excel Buffer" temporary;
        GenJnlLine: Record "Gen. Journal Line";
        Vendor: Record Vendor;

        DimMgt: Codeunit DimensionManagement;

        LastRow: Integer;
        RowNo: Integer;

        LineNo: Integer;

        // Column indexes
        ColVendorInvoiceNo: Integer;
        ColVendorNo: Integer;
        ColType: Integer;
        ColNo: Integer;
        ColPostingDesc: Integer;
        ColPostingDate: Integer;
        ColDocumentDate: Integer;
        ColDueDate: Integer;
        ColExpectedReceiptDate: Integer;
        ColDescription: Integer;
        ColUOM: Integer;
        ColQty: Integer;
        ColDirectUnitCost: Integer;
        ColAmount: Integer;
        ColDim1: Integer;
        ColDim2: Integer;
        ColDim3: Integer;
        ColDim4: Integer;

        // Values
        VendorInvoiceNo: Code[35];
        VendorNo: Code[20];
        AccountTypeTxt: Text;
        AccountNo: Code[20];

        PostingDesc: Text[100];
        LineDesc: Text[100];

        PostingDate: Date;
        DocumentDate: Date;
        DueDate: Date;
        ExpectedReceiptDate: Date;

        Qty: Decimal;
        DirectUnitCost: Decimal;
        Amount: Decimal;

        Dim1: Code[20];
        Dim2: Code[20];
        Dim3: Code[20];
        Dim4: Code[20];

        DimSetId: Integer;
    begin
        SheetName := 'Purchase Line';

        if not UploadIntoStream(
            'Select Purchase Journal Import Excel',
            '',
            'Excel Files (*.xlsx)|*.xlsx',
            FileName,
            InS)
        then
            exit;

        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();

        ExcelBuf.OpenBookStream(InS, SheetName);
        ExcelBuf.ReadSheet();

        LastRow := GetLastRowNo(ExcelBuf);
        if LastRow < 2 then
            Error('No data rows found on sheet "%1".', SheetName);

        // Find columns by header caption (row 1)
        ColVendorInvoiceNo := FindColumnNo(ExcelBuf, 1, 'Vendor Invoice No.');
        ColVendorNo := FindColumnNo(ExcelBuf, 1, 'Vendor No.');
        ColType := FindColumnNo(ExcelBuf, 1, 'Type');
        ColNo := FindColumnNo(ExcelBuf, 1, 'No.');
        ColPostingDesc := FindColumnNo(ExcelBuf, 1, 'Posting Description');
        ColPostingDate := FindColumnNo(ExcelBuf, 1, 'Posting Date');
        ColDocumentDate := FindColumnNo(ExcelBuf, 1, 'Document Date');
        ColDueDate := FindColumnNo(ExcelBuf, 1, 'Due Date');
        ColExpectedReceiptDate := FindColumnNo(ExcelBuf, 1, 'Expected Receipt Date');
        ColDescription := FindColumnNo(ExcelBuf, 1, 'Description');
        ColUOM := FindColumnNo(ExcelBuf, 1, 'Unit of Measure Code');
        ColQty := FindColumnNo(ExcelBuf, 1, 'Quantity');
        ColDirectUnitCost := FindColumnNo(ExcelBuf, 1, 'Direct Unit Cost');
        ColAmount := FindColumnNo(ExcelBuf, 1, 'Amount');
        ColDim1 := FindColumnNo(ExcelBuf, 1, 'Shortcut Dimension 1 Code');
        ColDim2 := FindColumnNo(ExcelBuf, 1, 'Shortcut Dimension 2 Code');
        ColDim3 := FindColumnNo(ExcelBuf, 1, 'Shortcut Dimension 3');
        ColDim4 := FindColumnNo(ExcelBuf, 1, 'Shortcut Dimension 4');

        LineNo := GetNextLineNo(JournalTemplateName, JournalBatchName);

        for RowNo := 2 to LastRow do begin
            VendorInvoiceNo := CopyStr(GetCellText(ExcelBuf, RowNo, ColVendorInvoiceNo), 1, MaxStrLen(VendorInvoiceNo));
            VendorNo := CopyStr(GetCellText(ExcelBuf, RowNo, ColVendorNo), 1, MaxStrLen(VendorNo));
            AccountTypeTxt := GetCellText(ExcelBuf, RowNo, ColType);
            AccountNo := CopyStr(GetCellText(ExcelBuf, RowNo, ColNo), 1, MaxStrLen(AccountNo));

            PostingDesc := CopyStr(GetCellText(ExcelBuf, RowNo, ColPostingDesc), 1, MaxStrLen(PostingDesc));
            LineDesc := CopyStr(GetCellText(ExcelBuf, RowNo, ColDescription), 1, MaxStrLen(LineDesc));

            PostingDate := GetCellDate(ExcelBuf, RowNo, ColPostingDate);
            DocumentDate := GetCellDate(ExcelBuf, RowNo, ColDocumentDate);
            DueDate := GetCellDate(ExcelBuf, RowNo, ColDueDate);
            ExpectedReceiptDate := GetCellDate(ExcelBuf, RowNo, ColExpectedReceiptDate);

            Qty := GetCellDecimal(ExcelBuf, RowNo, ColQty);
            DirectUnitCost := GetCellDecimal(ExcelBuf, RowNo, ColDirectUnitCost);
            Amount := GetCellDecimal(ExcelBuf, RowNo, ColAmount);

            Dim1 := CopyStr(GetCellText(ExcelBuf, RowNo, ColDim1), 1, 20);
            Dim2 := CopyStr(GetCellText(ExcelBuf, RowNo, ColDim2), 1, 20);
            Dim3 := CopyStr(GetCellText(ExcelBuf, RowNo, ColDim3), 1, 20);
            Dim4 := CopyStr(GetCellText(ExcelBuf, RowNo, ColDim4), 1, 20);

            // Skip empty rows
            if (VendorNo = '') and (AccountNo = '') and (VendorInvoiceNo = '') and (LineDesc = '') then
                continue;

            if VendorNo <> '' then
                if not Vendor.Get(VendorNo) then
                    Error('Row %1: Vendor %2 not found.', RowNo, VendorNo);

            if Amount = 0 then
                if (Qty <> 0) and (DirectUnitCost <> 0) then
                    Amount := Qty * DirectUnitCost;

            GenJnlLine.Init();
            GenJnlLine.Validate("Journal Template Name", JournalTemplateName);
            GenJnlLine.Validate("Journal Batch Name", JournalBatchName);
            GenJnlLine.Validate("Line No.", LineNo);

            // Purchase journal style (expense line with vendor balancing)
            GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::Vendor);
            if VendorNo <> '' then
                GenJnlLine.Validate("Bal. Account No.", VendorNo);

            if PostingDate <> 0D then
                GenJnlLine.Validate("Posting Date", PostingDate);

            if VendorInvoiceNo <> '' then begin
                GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Invoice);
                GenJnlLine.Validate("Document No.", VendorInvoiceNo);
                GenJnlLine.Validate("External Document No.", VendorInvoiceNo);
            end;

            if DocumentDate <> 0D then
                GenJnlLine.Validate("Document Date", DocumentDate);
            if DueDate <> 0D then
                GenJnlLine.Validate("Due Date", DueDate);

            // These fields are NOT always on table 81, so we validate by name only if the field exists
            if ExpectedReceiptDate <> 0D then
                TryValidateFieldByName(GenJnlLine, 'Expected Receipt Date', ExpectedReceiptDate);

            // Posting Description isn't on Gen. Journal Line in many versions.
            // We'll apply it to Description if Description is empty.
            if (GenJnlLine.Description = '') and (PostingDesc <> '') then
                GenJnlLine.Validate(Description, PostingDesc);

            if LineDesc <> '' then
                GenJnlLine.Validate(Description, LineDesc);

            // Account Type + No. from file
            SetAccountFromText(GenJnlLine, AccountTypeTxt, AccountNo);

            // Optional fields (only if they exist in YOUR table 81)
            if Qty <> 0 then
                TryValidateFieldByName(GenJnlLine, 'Quantity', Qty);

            if GetCellText(ExcelBuf, RowNo, ColUOM) <> '' then
                TryValidateFieldByName(GenJnlLine, 'Unit of Measure Code', CopyStr(GetCellText(ExcelBuf, RowNo, ColUOM), 1, 10));

            GenJnlLine.Validate(Amount, Amount);

            // Dimensions (1/2 direct + 3/4 via Dimension Set ID)
            DimSetId := GenJnlLine."Dimension Set ID";

            if Dim1 <> '' then
                GenJnlLine.Validate("Shortcut Dimension 1 Code", Dim1);
            if Dim2 <> '' then
                GenJnlLine.Validate("Shortcut Dimension 2 Code", Dim2);

            if (Dim3 <> '') or (Dim4 <> '') then begin
                if Dim3 <> '' then
                    DimMgt.ValidateShortcutDimValues(3, Dim3, DimSetId);
                if Dim4 <> '' then
                    DimMgt.ValidateShortcutDimValues(4, Dim4, DimSetId);

                if DimSetId <> GenJnlLine."Dimension Set ID" then
                    GenJnlLine.Validate("Dimension Set ID", DimSetId);
            end;

            GenJnlLine.Insert(true);
            LineNo += 10000;
        end;

        Message('Import complete. Lines were created in %1 / %2.', JournalTemplateName, JournalBatchName);
    end;

    // ---- SAFE FIELD VALIDATION (only if field exists) ----
    local procedure TryValidateFieldByName(var GenJnlLine: Record "Gen. Journal Line"; FieldName: Text; NewValue: Variant): Boolean
    var
        RecRef: RecordRef;
        FRef: FieldRef;
        i: Integer;
    begin
        RecRef.GetTable(GenJnlLine);

        // loop through all fields in the record and match on field name
        for i := 1 to RecRef.FieldCount do begin
            FRef := RecRef.FieldIndex(i); // i-th field (not field no.)
            if LowerCase(FRef.Name) = LowerCase(FieldName) then begin
                FRef.Validate(NewValue);
                RecRef.SetTable(GenJnlLine);
                exit(true);
            end;
        end;

        exit(false);
    end;

    local procedure SetAccountFromText(var GenJnlLine: Record "Gen. Journal Line"; AccountTypeTxt: Text; AccountNo: Code[20])
    var
        t: Text;
    begin
        t := LowerCase(DelChr(AccountTypeTxt, '=', ' '));

        if (t = '') and (AccountNo <> '') then
            t := 'g/laccount';

        if (t = 'g/laccount') or (t = 'g/l') or (t = 'glaccount') then
            GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account")
        else
            if (t = 'vendor') then
                GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Vendor)
            else
                if (t = 'customer') then
                    GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Customer)
                else
                    if (t = 'bankaccount') or (t = 'bank') then
                        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"Bank Account")
                    else
                        Error('Unsupported Type "%1". Allowed: G/L Account, Vendor, Customer, Bank Account.', AccountTypeTxt);

        if AccountNo <> '' then
            GenJnlLine.Validate("Account No.", AccountNo);
    end;

    local procedure GetNextLineNo(JournalTemplateName: Code[10]; JournalBatchName: Code[10]) NextLineNo: Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", JournalTemplateName);
        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure GetLastRowNo(var ExcelBuf: Record "Excel Buffer" temporary) LastRow: Integer
    begin
        ExcelBuf.Reset();
        if ExcelBuf.FindLast() then
            exit(ExcelBuf."Row No.");
        exit(0);
    end;

    local procedure FindColumnNo(var ExcelBuf: Record "Excel Buffer" temporary; HeaderRowNo: Integer; HeaderCaption: Text) ColNo: Integer
    var
        CellTxt: Text;
    begin
        ExcelBuf.Reset();
        ExcelBuf.SetRange("Row No.", HeaderRowNo);
        if ExcelBuf.FindSet() then
            repeat
                CellTxt := GetCellText(ExcelBuf, HeaderRowNo, ExcelBuf."Column No.");
                if DelChr(CellTxt, '=', ' ') = DelChr(HeaderCaption, '=', ' ') then
                    exit(ExcelBuf."Column No.");
            until ExcelBuf.Next() = 0;

        exit(0);
    end;

    local procedure GetCellText(var ExcelBuf: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer) ValueTxt: Text
    begin
        if ColNo = 0 then
            exit('');

        ExcelBuf.Reset();
        ExcelBuf.SetRange("Row No.", RowNo);
        ExcelBuf.SetRange("Column No.", ColNo);
        if ExcelBuf.FindFirst() then
            exit(ExcelBuf."Cell Value as Text");

        exit('');
    end;

    local procedure GetCellDecimal(var ExcelBuf: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer) DecValue: Decimal
    var
        Txt: Text;
    begin
        Txt := GetCellText(ExcelBuf, RowNo, ColNo);
        if Txt = '' then
            exit(0);

        Evaluate(DecValue, Txt);
        exit(DecValue);
    end;

    local procedure GetCellDate(var ExcelBuf: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer) DtValue: Date
    var
        Txt: Text;
    begin
        Txt := GetCellText(ExcelBuf, RowNo, ColNo);
        if Txt = '' then
            exit(0D);

        Evaluate(DtValue, Txt);
        exit(DtValue);
    end;
}