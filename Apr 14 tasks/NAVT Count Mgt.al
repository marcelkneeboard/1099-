codeunit 50130 "NAVT Count Mgt"
{
    procedure LoadCountLines(CountHeader: Record "NAVT Count Header")
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        CountLine: Record "NAVT Count Line";
        ExistingLine: Record "NAVT Count Line";
        ItemRec: Record Item;
        NextLineNo: Integer;
        ExpQty: Decimal;
    begin
        EnforceAssignmentHeader(CountHeader);

        CountLine.Reset();
        CountLine.SetRange("Document No.", CountHeader."No.");
        CountLine.DeleteAll();

        NextLineNo := 10000;

        ItemLedgEntry.Reset();
        ItemLedgEntry.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Lot No.");
        ItemLedgEntry.SetRange(Open, true);
        ItemLedgEntry.SetFilter("Remaining Quantity", '<>%1', 0);

        if CountHeader."Location Code" <> '' then
            ItemLedgEntry.SetRange("Location Code", CountHeader."Location Code");

        if ItemLedgEntry.FindSet() then
            repeat
                ExistingLine.Reset();
                ExistingLine.SetRange("Document No.", CountHeader."No.");
                ExistingLine.SetRange("Item No.", ItemLedgEntry."Item No.");
                ExistingLine.SetRange("Variant Code", ItemLedgEntry."Variant Code");
                ExistingLine.SetRange("Lot No.", ItemLedgEntry."Lot No.");

                if ExistingLine.FindFirst() then begin
                    ExistingLine."Expected Qty." := ExistingLine."Expected Qty." + ItemLedgEntry."Remaining Quantity";
                    ExistingLine."Original Count Group Qty." := ExistingLine."Expected Qty.";
                    ExistingLine.Modify(true);
                end else begin
                    Clear(ExpQty);
                    ExpQty := ItemLedgEntry."Remaining Quantity";

                    CountLine.Init();
                    CountLine."Document No." := CountHeader."No.";
                    CountLine."Line No." := NextLineNo;
                    CountLine."Parent Line No." := NextLineNo;
                    CountLine."Location Code" := ItemLedgEntry."Location Code";
                    CountLine."Item No." := ItemLedgEntry."Item No.";
                    CountLine."Variant Code" := ItemLedgEntry."Variant Code";
                    CountLine."Lot No." := ItemLedgEntry."Lot No.";
                    CountLine."Expected Qty." := ExpQty;
                    CountLine."Original Count Group Qty." := ExpQty;
                    CountLine."Counted Qty." := 0;
                    CountLine."Recount Qty." := 0;
                    CountLine."Final Count Qty." := 0;
                    CountLine."Variance Qty." := 0;
                    CountLine."Variance %" := 0;
                    CountLine."Approval Status" := CountLine."Approval Status"::"Not Required";
                    CountLine.Status := CountLine.Status::Open;
                    CountLine."Assigned User ID" := CountHeader."Assigned User ID";
                    CountLine."Item Exists" := true;

                    if ItemRec.Get(ItemLedgEntry."Item No.") then begin
                        CountLine.Description := ItemRec.Description;
                        CountLine.Barcode := ItemRec."NAVT Barcode";
                    end;

                    CountLine.Insert(true);
                    NextLineNo += 10000;
                end;
            until ItemLedgEntry.Next() = 0;

        CountHeader.Status := CountHeader.Status::Open;
        CountHeader.Modify(true);

        LogActivity(CountHeader."No.", 0, '', '', 0, 'LOAD_LINES',
          'Inventory count lines loaded', false, '');
    end;

    procedure ValidateCountLine(var CountLine: Record "NAVT Count Line")
    var
        SetupRec: Record "NAVT Count Setup";
        LotExpDate: Date;
        DaysRemaining: Integer;
        AlertText: Text[250];
        ExistingQty: Decimal;
    begin
        EnforceAssignmentLine(CountLine);

        CountLine.Alert := '';
        CountLine.Expired := false;
        CountLine."Short-Dated" := false;
        CountLine."Lot Expiration Date" := 0D;
        CountLine."Shelf Life Days Remaining" := 0;

        if CountLine."Counted Qty." < 0 then
            Error('Counted Qty. cannot be negative.');

        if CountLine."Recount Qty." < 0 then
            Error('Recount Qty. cannot be negative.');

        if CountLine."Recount Required" and (CountLine."Recount Qty." <> 0) then begin
            CountLine."Final Count Qty." := CountLine."Recount Qty.";
            CountLine."Recount Done" := true;
        end else
            CountLine."Final Count Qty." := CountLine."Counted Qty.";

        if CountLine."Lot No." <> '' then begin
            if not LotExistsForItem(CountLine."Item No.", CountLine."Lot No.", ExistingQty, LotExpDate) then begin
                AlertText := StrSubstNo('Wrong lot. Lot %1 is not valid for item %2.',
                  CountLine."Lot No.", CountLine."Item No.");
                CountLine.Alert := CopyStr(AlertText, 1, MaxStrLen(CountLine.Alert));
                LogActivity(CountLine."Document No.", CountLine."Line No.", CountLine."Item No.", CountLine."Lot No.",
                  CountLine."Counted Qty.", 'WRONG_LOT', AlertText, true, AlertText);
                Error(AlertText);
            end;

            CountLine."Lot Expiration Date" := LotExpDate;

            if LotExpDate <> 0D then begin
                DaysRemaining := LotExpDate - Today;
                CountLine."Shelf Life Days Remaining" := DaysRemaining;

                if DaysRemaining < 0 then begin
                    CountLine.Expired := true;
                    AlertText := StrSubstNo('Lot %1 is expired as of %2.', CountLine."Lot No.", Format(LotExpDate));
                    CountLine.Alert := CopyStr(AlertText, 1, MaxStrLen(CountLine.Alert));
                    LogActivity(CountLine."Document No.", CountLine."Line No.", CountLine."Item No.", CountLine."Lot No.",
                      CountLine."Counted Qty.", 'EXPIRED_LOT', AlertText, true, AlertText);
                    Error(AlertText);
                end;

                if GetSetup(SetupRec) then
                    if (SetupRec."Min Shelf Life Days" > 0) and (DaysRemaining < SetupRec."Min Shelf Life Days") then begin
                        CountLine."Short-Dated" := true;
                        AlertText := StrSubstNo('Lot %1 is short-dated with %2 days remaining.', CountLine."Lot No.", DaysRemaining);
                        CountLine.Alert := CopyStr(AlertText, 1, MaxStrLen(CountLine.Alert));
                        LogActivity(CountLine."Document No.", CountLine."Line No.", CountLine."Item No.", CountLine."Lot No.",
                          CountLine."Counted Qty.", 'SHORT_DATED', AlertText, false, '');
                    end;
            end;
        end;

        RecalculateVariance(CountLine);
        ApplyThresholdLogic(CountLine);
        ValidateSplitTotals(CountLine);

        if CountLine."Final Count Qty." = CountLine."Expected Qty." then
            CountLine.Status := CountLine.Status::Completed
        else
            if CountLine."Approval Required" then
                CountLine.Status := CountLine.Status::"Pending Approval"
            else
                CountLine.Status := CountLine.Status::"In Progress";

        CountLine."Counted By User ID" := UserId;
        CountLine."Last Updated Date-Time" := CurrentDateTime;
        CountLine.Modify(true);

        AutoCreateRemainderLine(CountLine);

        LogActivity(CountLine."Document No.", CountLine."Line No.", CountLine."Item No.", CountLine."Lot No.",
          CountLine."Final Count Qty.", 'VALIDATE_LINE',
          StrSubstNo('Validated count line for item %1 lot %2', CountLine."Item No.", CountLine."Lot No."),
          false, '');
    end;

    procedure ValidateDocument(DocumentNo: Code[50])
    var
        CountLine: Record "NAVT Count Line";
        CountHeader: Record "NAVT Count Header";
        HasApprovalRequired: Boolean;
    begin
        CountLine.Reset();
        CountLine.SetRange("Document No.", DocumentNo);

        if CountLine.FindSet() then
            repeat
                ValidateCountLine(CountLine);
                if CountLine."Approval Required" then
                    HasApprovalRequired := true;
            until CountLine.Next() = 0;

        if CountHeader.Get(DocumentNo) then begin
            if HasApprovalRequired then
                CountHeader.Status := CountHeader.Status::"Pending Approval"
            else
                CountHeader.Status := CountHeader.Status::"Ready to Adjust";

            CountHeader.Modify(true);
        end;

        LogActivity(DocumentNo, 0, '', '', 0, 'VALIDATE_DOC', 'Inventory count validated', false, '');
    end;

    procedure RequestRecount(DocumentNo: Code[50])
    var
        CountLine: Record "NAVT Count Line";
        SetupRec: Record "NAVT Count Setup";
        ThresholdQty: Decimal;
    begin
        if GetSetup(SetupRec) then
            ThresholdQty := SetupRec."Recount Qty Threshold"
        else
            ThresholdQty := 0;

        CountLine.Reset();
        CountLine.SetRange("Document No.", DocumentNo);

        if CountLine.FindSet() then
            repeat
                if Abs(CountLine."Variance Qty.") >= ThresholdQty then begin
                    CountLine."Recount Required" := true;
                    CountLine.Status := CountLine.Status::"In Progress";
                    CountLine.Modify(true);
                end;
            until CountLine.Next() = 0;

        LogActivity(DocumentNo, 0, '', '', 0, 'REQUEST_RECOUNT', 'Recount requested for qualifying lines', false, '');
    end;

    procedure ApproveVariances(DocumentNo: Code[50])
    var
        CountLine: Record "NAVT Count Line";
        CountHeader: Record "NAVT Count Header";
        SetupRec: Record "NAVT Count Setup";
    begin
        if GetSetup(SetupRec) then
            if (SetupRec."Approver User ID" <> '') and (SetupRec."Approver User ID" <> UserId) then
                Error('Only approver %1 can approve variances.', SetupRec."Approver User ID");

        CountLine.Reset();
        CountLine.SetRange("Document No.", DocumentNo);
        CountLine.SetRange("Approval Required", true);

        if CountLine.FindSet() then
            repeat
                CountLine."Approval Status" := CountLine."Approval Status"::Approved;
                CountLine.Status := CountLine.Status::"Ready to Adjust";
                CountLine.Modify(true);
            until CountLine.Next() = 0;

        if CountHeader.Get(DocumentNo) then begin
            CountHeader."Approved By User ID" := UserId;
            CountHeader."Approved Date-Time" := CurrentDateTime;
            CountHeader.Status := CountHeader.Status::"Ready to Adjust";
            CountHeader.Modify(true);
        end;

        LogActivity(DocumentNo, 0, '', '', 0, 'APPROVE', 'Variance approvals completed', false, '');
    end;

    procedure CreateAdjustmentJournal(DocumentNo: Code[50])
    var
        CountHeader: Record "NAVT Count Header";
        CountLine: Record "NAVT Count Line";
        ItemJnlLine: Record "Item Journal Line";
        SetupRec: Record "NAVT Count Setup";
        NextLineNo: Integer;
        TemplateName: Code[10];
        BatchName: Code[10];
    begin
        if not CountHeader.Get(DocumentNo) then
            Error('Count header %1 not found.', DocumentNo);

        if CountHeader."Journal Template Name" <> '' then
            TemplateName := CountHeader."Journal Template Name"
        else
            if GetSetup(SetupRec) then
                TemplateName := SetupRec."Journal Template Name";

        if CountHeader."Journal Batch Name" <> '' then
            BatchName := CountHeader."Journal Batch Name"
        else
            if GetSetup(SetupRec) then
                BatchName := SetupRec."Journal Batch Name";

        if TemplateName = '' then
            Error('Journal Template Name is required.');

        if BatchName = '' then
            Error('Journal Batch Name is required.');

        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", TemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", BatchName);
        if ItemJnlLine.FindLast() then
            NextLineNo := ItemJnlLine."Line No." + 10000
        else
            NextLineNo := 10000;

        CountLine.Reset();
        CountLine.SetRange("Document No.", DocumentNo);
        CountLine.SetRange("Adjustment Created", false);

        if CountLine.FindSet() then
            repeat
                if CountLine."Variance Qty." <> 0 then begin
                    if CountLine."Approval Required" then
                        if CountLine."Approval Status" <> CountLine."Approval Status"::Approved then
                            Error('Line %1 requires approval before adjustment.', CountLine."Line No.");

                    ItemJnlLine.Init();
                    ItemJnlLine."Journal Template Name" := TemplateName;
                    ItemJnlLine."Journal Batch Name" := BatchName;
                    ItemJnlLine."Line No." := NextLineNo;
                    ItemJnlLine.Validate("Posting Date", Today);

                    if CountLine."Variance Qty." > 0 then
                        ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::"Positive Adjmt.")
                    else
                        ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::"Negative Adjmt.");

                    ItemJnlLine.Validate("Item No.", CountLine."Item No.");
                    if CountLine."Location Code" <> '' then
                        ItemJnlLine.Validate("Location Code", CountLine."Location Code");

                    if CountLine."Variant Code" <> '' then
                        ItemJnlLine.Validate("Variant Code", CountLine."Variant Code");

                    ItemJnlLine.Validate(Quantity, Abs(CountLine."Variance Qty."));
                    ItemJnlLine.Description := CopyStr(StrSubstNo('Count Doc %1 Line %2', DocumentNo, CountLine."Line No."), 1, MaxStrLen(ItemJnlLine.Description));
                    ItemJnlLine.Insert(true);

                    CountLine."Adjustment Created" := true;
                    CountLine.Status := CountLine.Status::Completed;
                    CountLine.Modify(true);

                    NextLineNo += 10000;
                end;
            until CountLine.Next() = 0;

        CountHeader.Status := CountHeader.Status::Completed;
        CountHeader."Completed Date-Time" := CurrentDateTime;
        CountHeader.Modify(true);

        LogActivity(DocumentNo, 0, '', '', 0, 'CREATE_ADJUSTMENT', 'Adjustment journal lines created', false, '');
        Message('Adjustment journal lines created in %1 / %2.', TemplateName, BatchName);
    end;

    procedure AssignCountToUser(var CountHeader: Record "NAVT Count Header"; NewUserId: Code[50])
    var
        CountLine: Record "NAVT Count Line";
    begin
        if CountHeader."Assigned User ID" <> '' then
            if CountHeader."Assigned User ID" <> NewUserId then
                Error('This count is already assigned to %1.', CountHeader."Assigned User ID");

        CountHeader."Assigned User ID" := NewUserId;
        if CountHeader.Status = CountHeader.Status::Open then
            CountHeader.Status := CountHeader.Status::"In Progress";
        CountHeader.Modify(true);

        CountLine.Reset();
        CountLine.SetRange("Document No.", CountHeader."No.");
        if CountLine.FindSet() then
            repeat
                CountLine."Assigned User ID" := NewUserId;
                CountLine.Modify(true);
            until CountLine.Next() = 0;

        LogActivity(CountHeader."No.", 0, '', '', 0, 'ASSIGN',
          StrSubstNo('Assigned to user %1', NewUserId), false, '');
    end;

    procedure ProcessScan(var CountHeader: Record "NAVT Count Header")
    var
        ScanText: Text[100];
        ItemRec: Record Item;
        CountLine: Record "NAVT Count Line";
        NewCountLine: Record "NAVT Count Line";
        MaxLine: Record "NAVT Count Line";
        NextLineNo: Integer;
        ItemNoFromScan: Code[20];
        LotNoFromScan: Code[50];
        SepPos: Integer;
    begin
        EnforceAssignmentHeader(CountHeader);

        ScanText := DelChr(CountHeader."Last Scan Input", '<>', ' ');

        if ScanText = '' then
            exit;

        SepPos := StrPos(ScanText, '|');
        if SepPos > 0 then begin
            ItemNoFromScan := CopyStr(CopyStr(ScanText, 1, SepPos - 1), 1, MaxStrLen(ItemNoFromScan));
            LotNoFromScan := CopyStr(CopyStr(ScanText, SepPos + 1), 1, MaxStrLen(LotNoFromScan));
        end else begin
            if ItemRec.Get(ScanText) then
                ItemNoFromScan := ItemRec."No."
            else begin
                ItemRec.Reset();
                ItemRec.SetRange("NAVT Barcode", CopyStr(ScanText, 1, 50));
                if ItemRec.FindFirst() then
                    ItemNoFromScan := ItemRec."No."
                else
                    Error('Scanned barcode or item %1 was not found.', ScanText);
            end;
        end;

        CountLine.Reset();
        CountLine.SetRange("Document No.", CountHeader."No.");
        CountLine.SetRange("Item No.", ItemNoFromScan);

        if LotNoFromScan <> '' then
            CountLine.SetRange("Lot No.", LotNoFromScan);

        if CountLine.FindFirst() then begin
            CountLine."Counted Qty." := CountLine."Counted Qty." + 1;
            ValidateCountLine(CountLine);
        end else begin
            MaxLine.Reset();
            MaxLine.SetRange("Document No.", CountHeader."No.");
            if MaxLine.FindLast() then
                NextLineNo := MaxLine."Line No." + 10000
            else
                NextLineNo := 10000;

            NewCountLine.Init();
            NewCountLine."Document No." := CountHeader."No.";
            NewCountLine."Line No." := NextLineNo;
            NewCountLine."Parent Line No." := NextLineNo;
            NewCountLine."Location Code" := CountHeader."Location Code";
            NewCountLine."Item No." := ItemNoFromScan;
            NewCountLine."Lot No." := LotNoFromScan;
            NewCountLine."Expected Qty." := 0;
            NewCountLine."Original Count Group Qty." := 0;
            NewCountLine."Counted Qty." := 1;
            NewCountLine."Final Count Qty." := 1;
            NewCountLine."Assigned User ID" := CountHeader."Assigned User ID";
            NewCountLine."Approval Status" := NewCountLine."Approval Status"::"Not Required";
            NewCountLine.Status := NewCountLine.Status::"In Progress";
            NewCountLine.Alert := 'Scanned item was not in expected count list. Blind count line created.';
            if ItemRec.Get(ItemNoFromScan) then begin
                NewCountLine.Description := ItemRec.Description;
                NewCountLine.Barcode := ItemRec."NAVT Barcode";
            end;
            NewCountLine.Insert(true);
            ValidateCountLine(NewCountLine);
        end;

        LogActivity(CountHeader."No.", 0, ItemNoFromScan, LotNoFromScan, 1, 'SCAN',
          StrSubstNo('Processed scan %1', ScanText), false, '');

        CountHeader."Last Scan Input" := '';
        CountHeader.Modify(true);
    end;

    procedure SplitLineByLot(var CountLine: Record "NAVT Count Line")
    var
        NewCountLine: Record "NAVT Count Line";
        ExistingLine: Record "NAVT Count Line";
        NextLineNo: Integer;
    begin
        EnforceAssignmentLine(CountLine);

        ExistingLine.Reset();
        ExistingLine.SetRange("Document No.", CountLine."Document No.");
        if ExistingLine.FindLast() then
            NextLineNo := ExistingLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewCountLine.Init();
        NewCountLine."Document No." := CountLine."Document No.";
        NewCountLine."Line No." := NextLineNo;

        if CountLine."Parent Line No." <> 0 then
            NewCountLine."Parent Line No." := CountLine."Parent Line No."
        else
            NewCountLine."Parent Line No." := CountLine."Line No.";

        NewCountLine."Location Code" := CountLine."Location Code";
        NewCountLine."Item No." := CountLine."Item No.";
        NewCountLine.Description := CountLine.Description;
        NewCountLine."Variant Code" := CountLine."Variant Code";
        NewCountLine.Barcode := CountLine.Barcode;
        NewCountLine."Expected Qty." := CountLine."Expected Qty.";
        NewCountLine."Original Count Group Qty." := CountLine."Original Count Group Qty.";
        NewCountLine."Counted Qty." := 0;
        NewCountLine."Final Count Qty." := 0;
        NewCountLine."Approval Status" := NewCountLine."Approval Status"::"Not Required";
        NewCountLine.Status := NewCountLine.Status::Open;
        NewCountLine."Assigned User ID" := CountLine."Assigned User ID";
        NewCountLine."Lot Split Line" := true;
        NewCountLine.Insert(true);

        LogActivity(CountLine."Document No.", CountLine."Line No.", CountLine."Item No.", '', 0, 'SPLIT_LINE',
          StrSubstNo('Created split lot line %1', NewCountLine."Line No."), false, '');
    end;

    local procedure RecalculateVariance(var CountLine: Record "NAVT Count Line")
    begin
        CountLine."Variance Qty." := CountLine."Final Count Qty." - CountLine."Expected Qty.";

        if CountLine."Expected Qty." <> 0 then
            CountLine."Variance %" := Round((CountLine."Variance Qty." / CountLine."Expected Qty.") * 100, 0.00001)
        else
            if CountLine."Final Count Qty." <> 0 then
                CountLine."Variance %" := 100
            else
                CountLine."Variance %" := 0;
    end;

    local procedure ApplyThresholdLogic(var CountLine: Record "NAVT Count Line")
    var
        SetupRec: Record "NAVT Count Setup";
        ThresholdHit: Boolean;
    begin
        CountLine."Threshold Exceeded" := false;
        CountLine."Approval Required" := false;
        CountLine."Recount Required" := false;

        if GetSetup(SetupRec) then begin
            if (SetupRec."Variance Qty Threshold" > 0) and (Abs(CountLine."Variance Qty.") >= SetupRec."Variance Qty Threshold") then
                ThresholdHit := true;

            if (SetupRec."Variance % Threshold" > 0) and (Abs(CountLine."Variance %") >= SetupRec."Variance % Threshold") then
                ThresholdHit := true;

            if ThresholdHit then begin
                CountLine."Threshold Exceeded" := true;
                CountLine."Approval Required" := true;

                if CountLine."Approval Status" = CountLine."Approval Status"::"Not Required" then
                    CountLine."Approval Status" := CountLine."Approval Status"::Pending;

                CountLine.Alert := CopyStr('Threshold exceeded. Approval required.', 1, MaxStrLen(CountLine.Alert));
            end else
                CountLine."Approval Status" := CountLine."Approval Status"::"Not Required";

            if (SetupRec."Recount Qty Threshold" > 0) and (Abs(CountLine."Variance Qty.") >= SetupRec."Recount Qty Threshold") then
                CountLine."Recount Required" := true;
        end;
    end;

    local procedure ValidateSplitTotals(CurrentCountLine: Record "NAVT Count Line")
    var
        CountLine: Record "NAVT Count Line";
        TotalCounted: Decimal;
        ParentLineNo: Integer;
    begin
        if CurrentCountLine."Parent Line No." <> 0 then
            ParentLineNo := CurrentCountLine."Parent Line No."
        else
            ParentLineNo := CurrentCountLine."Line No.";

        CountLine.Reset();
        CountLine.SetRange("Document No.", CurrentCountLine."Document No.");
        CountLine.SetRange("Parent Line No.", ParentLineNo);

        if CountLine.FindSet() then
            repeat
                if CountLine."Recount Required" and (CountLine."Recount Qty." <> 0) then
                    TotalCounted += CountLine."Recount Qty."
                else
                    TotalCounted += CountLine."Counted Qty.";
            until CountLine.Next() = 0;

        if CurrentCountLine."Original Count Group Qty." = 0 then
            exit;

        if TotalCounted < 0 then
            Error('Total counted quantity cannot be negative.');
    end;

    local procedure AutoCreateRemainderLine(CountLine: Record "NAVT Count Line")
    var
        ExistingRemainder: Record "NAVT Count Line";
        NewLine: Record "NAVT Count Line";
        MaxLine: Record "NAVT Count Line";
        NextLineNo: Integer;
        RemainingQty: Decimal;
        ParentLineNo: Integer;
        TotalCounted: Decimal;
        WorkLine: Record "NAVT Count Line";
    begin
        if CountLine."Counted Qty." <= 0 then
            exit;

        if CountLine."Parent Line No." <> 0 then
            ParentLineNo := CountLine."Parent Line No."
        else
            ParentLineNo := CountLine."Line No.";

        WorkLine.Reset();
        WorkLine.SetRange("Document No.", CountLine."Document No.");
        WorkLine.SetRange("Parent Line No.", ParentLineNo);
        if WorkLine.FindSet() then
            repeat
                if WorkLine."Recount Required" and (WorkLine."Recount Qty." <> 0) then
                    TotalCounted += WorkLine."Recount Qty."
                else
                    TotalCounted += WorkLine."Counted Qty.";
            until WorkLine.Next() = 0;

        RemainingQty := CountLine."Expected Qty." - TotalCounted;

        if RemainingQty <= 0 then
            exit;

        ExistingRemainder.Reset();
        ExistingRemainder.SetRange("Document No.", CountLine."Document No.");
        ExistingRemainder.SetRange("Parent Line No.", ParentLineNo);
        ExistingRemainder.SetRange("Auto-Created Remainder", true);
        ExistingRemainder.SetRange("Counted Qty.", 0);

        if ExistingRemainder.FindFirst() then begin
            ExistingRemainder."Expected Qty." := RemainingQty;
            ExistingRemainder.Modify(true);
            exit;
        end;

        MaxLine.Reset();
        MaxLine.SetRange("Document No.", CountLine."Document No.");
        if MaxLine.FindLast() then
            NextLineNo := MaxLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewLine.Init();
        NewLine."Document No." := CountLine."Document No.";
        NewLine."Line No." := NextLineNo;
        NewLine."Parent Line No." := ParentLineNo;
        NewLine."Location Code" := CountLine."Location Code";
        NewLine."Item No." := CountLine."Item No.";
        NewLine.Description := CountLine.Description;
        NewLine."Variant Code" := CountLine."Variant Code";
        NewLine.Barcode := CountLine.Barcode;
        NewLine."Lot No." := '';
        NewLine."Expected Qty." := RemainingQty;
        NewLine."Original Count Group Qty." := CountLine."Original Count Group Qty.";
        NewLine."Counted Qty." := 0;
        NewLine."Final Count Qty." := 0;
        NewLine."Approval Status" := NewLine."Approval Status"::"Not Required";
        NewLine.Status := NewLine.Status::Open;
        NewLine."Assigned User ID" := CountLine."Assigned User ID";
        NewLine."Lot Split Line" := true;
        NewLine."Auto-Created Remainder" := true;
        NewLine.Alert := 'Remaining quantity line auto-created.';
        NewLine.Insert(true);

        LogActivity(CountLine."Document No.", NewLine."Line No.", CountLine."Item No.", '', 0, 'AUTO_REMAINDER',
          StrSubstNo('Auto-created remainder line for expected qty %1', RemainingQty), false, '');
    end;

    local procedure LotExistsForItem(ItemNo: Code[20]; LotNo: Code[50]; var ExistingQty: Decimal; var LotExpDate: Date): Boolean
    var
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        Clear(ExistingQty);
        Clear(LotExpDate);

        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Item No.", ItemNo);
        ItemLedgEntry.SetRange("Lot No.", LotNo);

        if ItemLedgEntry.FindSet() then begin
            repeat
                ExistingQty += ItemLedgEntry.Quantity;

                if (LotExpDate = 0D) or
                   ((ItemLedgEntry."Expiration Date" <> 0D) and (ItemLedgEntry."Expiration Date" < LotExpDate))
                then
                    LotExpDate := ItemLedgEntry."Expiration Date";
            until ItemLedgEntry.Next() = 0;

            exit(true);
        end;

        exit(false);
    end;

    local procedure GetSetup(var SetupRec: Record "NAVT Count Setup"): Boolean
    begin
        if SetupRec.Get('SETUP') then
            exit(true);

        exit(false);
    end;

    local procedure EnforceAssignmentHeader(CountHeader: Record "NAVT Count Header")
    begin
        if CountHeader."Assigned User ID" = '' then
            exit;

        if CountHeader."Assigned User ID" <> UserId then
            Error('This count is assigned to %1.', CountHeader."Assigned User ID");
    end;

    local procedure EnforceAssignmentLine(CountLine: Record "NAVT Count Line")
    var
        CountHeader: Record "NAVT Count Header";
    begin
        if not CountHeader.Get(CountLine."Document No.") then
            exit;

        EnforceAssignmentHeader(CountHeader);
    end;

    local procedure LogActivity(DocumentNo: Code[50]; LineNo: Integer; ItemNo: Code[20]; LotNo: Code[50]; Quantity: Decimal; ActionTxt: Text[100]; DetailsTxt: Text[250]; ErrorFlag: Boolean; ErrorMessage: Text[250])
    var
        LogEntry: Record "NAVT Count Activity Log";
    begin
        LogEntry.Init();
        LogEntry."Document No." := DocumentNo;
        LogEntry."Line No." := LineNo;
        LogEntry."User ID" := UserId;
        LogEntry."Activity Date-Time" := CurrentDateTime;
        LogEntry.Action := ActionTxt;
        LogEntry.Details := DetailsTxt;
        LogEntry."Item No." := ItemNo;
        LogEntry."Lot No." := LotNo;
        LogEntry.Quantity := Quantity;
        LogEntry."Error Flag" := ErrorFlag;
        LogEntry."Error Message" := ErrorMessage;
        LogEntry.Insert(true);
    end;
}