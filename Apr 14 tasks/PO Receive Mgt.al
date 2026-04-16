codeunit 50120 "NAVT PO Receive Mgt"
{
    procedure CreateReceiveFromPurchaseOrder(PurchHeader: Record "Purchase Header"): Record "NAVT PO Receive Header"
    var
        ReceiveHeader: Record "NAVT PO Receive Header";
    begin
        PurchHeader.TestField("Document Type", PurchHeader."Document Type"::Order);

        ReceiveHeader.Init();
        ReceiveHeader."No." := CopyStr(Format(CreateGuid()), 1, 50);
        ReceiveHeader."Purchase Order No." := PurchHeader."No.";
        ReceiveHeader."Buy-from Vendor No." := PurchHeader."Buy-from Vendor No.";
        ReceiveHeader."Location Code" := PurchHeader."Location Code";
        ReceiveHeader.Status := ReceiveHeader.Status::Open;
        ReceiveHeader."Assigned User ID" := '';
        ReceiveHeader."Created Date-Time" := CurrentDateTime;
        ReceiveHeader."Created By" := UserId;
        ReceiveHeader.Insert(true);

        LogActivity(ReceiveHeader."No.", 0, PurchHeader."No.", 0, '', '', 0, 'CREATE',
          StrSubstNo('Receive document created from PO %1', PurchHeader."No."), false, '');

        exit(ReceiveHeader);
    end;

    procedure LoadPurchaseLines(ReceiveHeader: Record "NAVT PO Receive Header")
    var
        PurchLine: Record "Purchase Line";
        ReceiveLine: Record "NAVT PO Receive Line";
        NextLineNo: Integer;
        QtyToReceive: Decimal;
    begin
        ReceiveLine.SetRange("Document No.", ReceiveHeader."No.");
        ReceiveLine.DeleteAll();

        PurchLine.Reset();
        PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
        PurchLine.SetRange("Document No.", ReceiveHeader."Purchase Order No.");
        PurchLine.SetRange(Type, PurchLine.Type::Item);

        if PurchLine.FindSet() then begin
            NextLineNo := 10000;
            repeat
                QtyToReceive := PurchLine.Quantity - PurchLine."Quantity Received";

                if QtyToReceive > 0 then begin
                    ReceiveLine.Init();
                    ReceiveLine."Document No." := ReceiveHeader."No.";
                    ReceiveLine."Line No." := NextLineNo;
                    ReceiveLine."Parent Line No." := NextLineNo;
                    ReceiveLine."Purchase Order No." := PurchLine."Document No.";
                    ReceiveLine."Purchase Line No." := PurchLine."Line No.";
                    ReceiveLine."Item No." := PurchLine."No.";
                    ReceiveLine."Expected Item No." := PurchLine."No.";
                    ReceiveLine.Description := PurchLine.Description;
                    ReceiveLine."Variant Code" := PurchLine."Variant Code";
                    ReceiveLine."Location Code" := PurchLine."Location Code";
                    ReceiveLine."Assigned User ID" := ReceiveHeader."Assigned User ID";
                    ReceiveLine.Quantity := PurchLine.Quantity;
                    ReceiveLine."Qty. to Receive" := QtyToReceive;
                    ReceiveLine."Original Qty. to Receive" := QtyToReceive;
                    ReceiveLine."Qty. Received" := 0;
                    ReceiveLine."ASN Expected Qty." := GetASNExpectedQty(
                        ReceiveHeader."ASN No.",
                        PurchLine."Document No.",
                        PurchLine."Line No.");
                    ReceiveLine."ASN Match" := false;
                    ReceiveLine.Alert := '';
                    ReceiveLine.Status := ReceiveLine.Status::Open;
                    ReceiveLine."Lot Split Line" := false;
                    ReceiveLine."Auto-Created Remainder" := false;
                    ReceiveLine.Insert(true);

                    NextLineNo += 10000;
                end;
            until PurchLine.Next() = 0;
        end;

        LogActivity(ReceiveHeader."No.", 0, ReceiveHeader."Purchase Order No.", 0, '', '', 0, 'LOAD_LINES',
          'Purchase lines loaded into receive document', false, '');
    end;

    procedure LoadASNComparison(ReceiveHeader: Record "NAVT PO Receive Header")
    var
        ReceiveLine: Record "NAVT PO Receive Line";
    begin
        ReceiveLine.Reset();
        ReceiveLine.SetRange("Document No.", ReceiveHeader."No.");

        if ReceiveLine.FindSet() then
            repeat
                ReceiveLine."ASN Expected Qty." := GetASNExpectedQty(
                    ReceiveHeader."ASN No.",
                    ReceiveLine."Purchase Order No.",
                    ReceiveLine."Purchase Line No.");

                if ReceiveLine."ASN Expected Qty." = 0 then
                    ReceiveLine.Alert := 'No ASN quantity found.'
                else
                    ReceiveLine.Alert := '';

                ReceiveLine.Modify(true);
            until ReceiveLine.Next() = 0;

        LogActivity(ReceiveHeader."No.", 0, ReceiveHeader."Purchase Order No.", 0, '', '', 0, 'LOAD_ASN',
          'ASN comparison loaded', false, '');
    end;

    procedure ValidateReceiveLine(var ReceiveLine: Record "NAVT PO Receive Line")
    var
        LotExpDate: Date;
        DaysRemaining: Integer;
        LotQtyFound: Decimal;
        AlertText: Text[250];
    begin
        EnforceAssignment(ReceiveLine."Document No.");

        ReceiveLine.Alert := '';
        ReceiveLine.Expired := false;
        ReceiveLine."Short-Dated" := false;
        ReceiveLine."Lot Expiration Date" := 0D;
        ReceiveLine."Shelf Life Days Remaining" := 0;

        if ReceiveLine."Expected Item No." <> '' then
            if ReceiveLine."Item No." <> ReceiveLine."Expected Item No." then begin
                AlertText := StrSubstNo('Wrong item. Expected %1 but line contains %2.',
                  ReceiveLine."Expected Item No.", ReceiveLine."Item No.");
                ReceiveLine.Alert := CopyStr(AlertText, 1, MaxStrLen(ReceiveLine.Alert));
                LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
                  ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", ReceiveLine."Lot No.", ReceiveLine."Qty. Received",
                  'WRONG_ITEM', AlertText, true, AlertText);
                Error(AlertText);
            end;

        if ReceiveLine."Qty. Received" < 0 then
            Error('Received quantity cannot be negative.');

        if ReceiveLine."Qty. Received" > ReceiveLine."Qty. to Receive" then
            Error('Received quantity cannot be greater than Qty. to Receive on that split line.');

        if ItemRequiresLotTracking(ReceiveLine."Item No.") then
            if ReceiveLine."Qty. Received" > 0 then
                if ReceiveLine."Lot No." = '' then
                    Error('Lot No. is required for item %1.', ReceiveLine."Item No.");

        if ReceiveLine."Lot No." <> '' then begin
            if not LotValidForItem(ReceiveLine."Item No.", ReceiveLine."Lot No.", LotQtyFound, LotExpDate) then begin
                AlertText := StrSubstNo('Wrong lot. Lot %1 is not valid for item %2.',
                  ReceiveLine."Lot No.", ReceiveLine."Item No.");
                ReceiveLine.Alert := CopyStr(AlertText, 1, MaxStrLen(ReceiveLine.Alert));
                LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
                  ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", ReceiveLine."Lot No.", ReceiveLine."Qty. Received",
                  'WRONG_LOT', AlertText, true, AlertText);
                Error(AlertText);
            end;

            ReceiveLine."Lot Expiration Date" := LotExpDate;

            if LotExpDate <> 0D then begin
                DaysRemaining := LotExpDate - Today;
                ReceiveLine."Shelf Life Days Remaining" := DaysRemaining;

                if DaysRemaining < 0 then begin
                    ReceiveLine.Expired := true;
                    AlertText := StrSubstNo('Lot %1 is expired as of %2.', ReceiveLine."Lot No.", Format(LotExpDate));
                    ReceiveLine.Alert := CopyStr(AlertText, 1, MaxStrLen(ReceiveLine.Alert));
                    LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
                      ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", ReceiveLine."Lot No.", ReceiveLine."Qty. Received",
                      'EXPIRED_LOT', AlertText, true, AlertText);
                    Error(AlertText);
                end;

                if DaysRemaining < 30 then begin
                    ReceiveLine."Short-Dated" := true;
                    AlertText := StrSubstNo('Lot %1 is short-dated with %2 days remaining.',
                      ReceiveLine."Lot No.", DaysRemaining);
                    ReceiveLine.Alert := CopyStr(AlertText, 1, MaxStrLen(ReceiveLine.Alert));

                    LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
                      ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", ReceiveLine."Lot No.", ReceiveLine."Qty. Received",
                      'SHORT_DATED_LOT', AlertText, false, '');
                end;
            end;
        end;

        ValidateSplitTotals(ReceiveLine);
        UpdateASNMatch(ReceiveLine);

        if ReceiveLine."Qty. Received" = 0 then
            ReceiveLine.Status := ReceiveLine.Status::Open
        else
            if ReceiveLine."Qty. Received" < ReceiveLine."Qty. to Receive" then
                ReceiveLine.Status := ReceiveLine.Status::"In Progress"
            else
                ReceiveLine.Status := ReceiveLine.Status::Completed;

        ReceiveLine."Received By User ID" := UserId;
        ReceiveLine."Last Updated Date-Time" := CurrentDateTime;
        ReceiveLine.Modify(true);

        AutoCreateRemainderLine(ReceiveLine);

        LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
          ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", ReceiveLine."Lot No.", ReceiveLine."Qty. Received",
          'VALIDATE_LINE',
          StrSubstNo('Validated item %1, qty received %2, lot %3',
          ReceiveLine."Item No.", ReceiveLine."Qty. Received", ReceiveLine."Lot No."), false, '');
    end;

    procedure ValidateDocument(DocumentNo: Code[50])
    var
        ReceiveLine: Record "NAVT PO Receive Line";
    begin
        ReceiveLine.SetRange("Document No.", DocumentNo);
        if ReceiveLine.FindSet() then
            repeat
                ValidateReceiveLine(ReceiveLine);
            until ReceiveLine.Next() = 0;

        LogActivity(DocumentNo, 0, '', 0, '', '', 0, 'VALIDATE_DOC', 'Full receive document validated', false, '');
    end;

    procedure FinalizeReceiving(DocumentNo: Code[50])
    var
        ReceiveHeader: Record "NAVT PO Receive Header";
        ReceiveLine: Record "NAVT PO Receive Line";
        PurchLine: Record "Purchase Line";
        WorkReceiveLine: Record "NAVT PO Receive Line";
        LastPurchLineNo: Integer;
        TotalReceived: Decimal;
        QtyRequired: Decimal;
        LotSummary: Text[250];
        AnyReceived: Boolean;
    begin
        ReceiveHeader.Get(DocumentNo);

        LastPurchLineNo := 0;

        ReceiveLine.Reset();
        ReceiveLine.SetCurrentKey("Document No.", "Purchase Line No.");
        ReceiveLine.SetRange("Document No.", DocumentNo);

        if ReceiveLine.FindSet() then
            repeat
                if ReceiveLine."Purchase Line No." <> LastPurchLineNo then begin
                    LastPurchLineNo := ReceiveLine."Purchase Line No.";

                    PurchLine.Reset();
                    PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                    PurchLine.SetRange("Document No.", ReceiveLine."Purchase Order No.");
                    PurchLine.SetRange("Line No.", ReceiveLine."Purchase Line No.");

                    if PurchLine.FindFirst() then begin
                        TotalReceived := 0;

                        WorkReceiveLine.Reset();
                        WorkReceiveLine.SetRange("Document No.", DocumentNo);
                        WorkReceiveLine.SetRange("Purchase Line No.", ReceiveLine."Purchase Line No.");

                        if WorkReceiveLine.FindSet() then
                            repeat
                                TotalReceived += WorkReceiveLine."Qty. Received";
                            until WorkReceiveLine.Next() = 0;

                        LotSummary := BuildLotSummary(DocumentNo, ReceiveLine."Purchase Line No.");
                        QtyRequired := PurchLine.Quantity - PurchLine."Quantity Received";

                        if TotalReceived > 0 then begin
                            AnyReceived := true;

                            PurchLine.Validate("Qty. to Receive", TotalReceived);
                            PurchLine."NAVT Received Qty." := TotalReceived;
                            PurchLine."NAVT Receiver User ID" := UserId;
                            PurchLine."NAVT Receive Doc No." := DocumentNo;
                            PurchLine."NAVT Receive Lot Summary" := CopyStr(LotSummary, 1, MaxStrLen(PurchLine."NAVT Receive Lot Summary"));
                            PurchLine."NAVT ASN Qty." := ReceiveLine."ASN Expected Qty.";
                            PurchLine."NAVT Last Receive Date-Time" := CurrentDateTime;

                            if TotalReceived >= QtyRequired then
                                PurchLine."NAVT Receive Status" := PurchLine."NAVT Receive Status"::Completed
                            else
                                PurchLine."NAVT Receive Status" := PurchLine."NAVT Receive Status"::"In Progress";

                            PurchLine.Modify(true);
                        end;
                    end;
                end;
            until ReceiveLine.Next() = 0;

        if not AnyReceived then
            Error('There is nothing to finalize. No quantities have been received.');

        ReceiveHeader.Status := ReceiveHeader.Status::Completed;
        ReceiveHeader."Completed Date-Time" := CurrentDateTime;
        ReceiveHeader.Modify(true);

        LogActivity(DocumentNo, 0, ReceiveHeader."Purchase Order No.", 0, '', '', 0, 'FINALIZE',
          'Receive quantities written back to purchase order', false, '');

        Message('Receive document %1 has been finalized for PO %2.', DocumentNo, ReceiveHeader."Purchase Order No.");
    end;

    procedure AssignReceiveToUser(var ReceiveHeader: Record "NAVT PO Receive Header"; NewUserId: Code[50])
    var
        ReceiveLine: Record "NAVT PO Receive Line";
    begin
        if ReceiveHeader."Assigned User ID" <> '' then
            if ReceiveHeader."Assigned User ID" <> NewUserId then
                Error('This receive document is already assigned to %1.', ReceiveHeader."Assigned User ID");

        ReceiveHeader."Assigned User ID" := NewUserId;
        if ReceiveHeader."Started Date-Time" = 0DT then
            ReceiveHeader."Started Date-Time" := CurrentDateTime;
        ReceiveHeader.Status := ReceiveHeader.Status::"In Progress";
        ReceiveHeader.Modify(true);

        ReceiveLine.Reset();
        ReceiveLine.SetRange("Document No.", ReceiveHeader."No.");
        if ReceiveLine.FindSet() then
            repeat
                ReceiveLine."Assigned User ID" := NewUserId;
                ReceiveLine.Modify(true);
            until ReceiveLine.Next() = 0;

        LogActivity(ReceiveHeader."No.", 0, ReceiveHeader."Purchase Order No.", 0, '', '', 0, 'ASSIGN',
          StrSubstNo('Assigned to user %1', NewUserId), false, '');
    end;

    procedure SplitLineByLot(var ReceiveLine: Record "NAVT PO Receive Line")
    var
        NewReceiveLine: Record "NAVT PO Receive Line";
        ExistingReceiveLine: Record "NAVT PO Receive Line";
        NextLineNo: Integer;
    begin
        EnforceAssignment(ReceiveLine."Document No.");

        ExistingReceiveLine.Reset();
        ExistingReceiveLine.SetRange("Document No.", ReceiveLine."Document No.");
        if ExistingReceiveLine.FindLast() then
            NextLineNo := ExistingReceiveLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewReceiveLine.Init();
        NewReceiveLine."Document No." := ReceiveLine."Document No.";
        NewReceiveLine."Line No." := NextLineNo;

        if ReceiveLine."Parent Line No." <> 0 then
            NewReceiveLine."Parent Line No." := ReceiveLine."Parent Line No."
        else
            NewReceiveLine."Parent Line No." := ReceiveLine."Line No.";

        NewReceiveLine."Purchase Order No." := ReceiveLine."Purchase Order No.";
        NewReceiveLine."Purchase Line No." := ReceiveLine."Purchase Line No.";
        NewReceiveLine."Item No." := ReceiveLine."Item No.";
        NewReceiveLine."Expected Item No." := ReceiveLine."Expected Item No.";
        NewReceiveLine.Description := ReceiveLine.Description;
        NewReceiveLine."Variant Code" := ReceiveLine."Variant Code";
        NewReceiveLine."Location Code" := ReceiveLine."Location Code";
        NewReceiveLine."Assigned User ID" := ReceiveLine."Assigned User ID";
        NewReceiveLine.Quantity := ReceiveLine.Quantity;
        NewReceiveLine."Qty. to Receive" := ReceiveLine."Qty. to Receive";
        NewReceiveLine."Original Qty. to Receive" := ReceiveLine."Original Qty. to Receive";
        NewReceiveLine."Qty. Received" := 0;
        NewReceiveLine."ASN Expected Qty." := ReceiveLine."ASN Expected Qty.";
        NewReceiveLine."ASN Match" := false;
        NewReceiveLine.Alert := '';
        NewReceiveLine.Status := NewReceiveLine.Status::Open;
        NewReceiveLine."Lot Split Line" := true;
        NewReceiveLine."Auto-Created Remainder" := false;
        NewReceiveLine.Insert(true);

        LogActivity(ReceiveLine."Document No.", ReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
          ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", '', 0, 'SPLIT_LINE',
          StrSubstNo('Created split lot line %1 for purchase line %2', NewReceiveLine."Line No.", ReceiveLine."Purchase Line No."),
          false, '');
    end;

    local procedure AutoCreateRemainderLine(ReceiveLine: Record "NAVT PO Receive Line")
    var
        ExistingRemainder: Record "NAVT PO Receive Line";
        NewReceiveLine: Record "NAVT PO Receive Line";
        MaxReceiveLine: Record "NAVT PO Receive Line";
        NextLineNo: Integer;
        RemainingQty: Decimal;
        ParentLineNo: Integer;
        TotalReceived: Decimal;
        WorkReceiveLine: Record "NAVT PO Receive Line";
    begin
        if ReceiveLine."Qty. Received" <= 0 then
            exit;

        if ReceiveLine."Parent Line No." <> 0 then
            ParentLineNo := ReceiveLine."Parent Line No."
        else
            ParentLineNo := ReceiveLine."Line No.";

        WorkReceiveLine.Reset();
        WorkReceiveLine.SetRange("Document No.", ReceiveLine."Document No.");
        WorkReceiveLine.SetRange("Purchase Line No.", ReceiveLine."Purchase Line No.");
        WorkReceiveLine.SetRange("Parent Line No.", ParentLineNo);

        if WorkReceiveLine.FindSet() then
            repeat
                TotalReceived += WorkReceiveLine."Qty. Received";
            until WorkReceiveLine.Next() = 0;

        RemainingQty := ReceiveLine."Original Qty. to Receive" - TotalReceived;

        if RemainingQty <= 0 then
            exit;

        ExistingRemainder.Reset();
        ExistingRemainder.SetRange("Document No.", ReceiveLine."Document No.");
        ExistingRemainder.SetRange("Purchase Line No.", ReceiveLine."Purchase Line No.");
        ExistingRemainder.SetRange("Parent Line No.", ParentLineNo);
        ExistingRemainder.SetRange("Auto-Created Remainder", true);
        ExistingRemainder.SetRange("Qty. Received", 0);

        if ExistingRemainder.FindFirst() then begin
            ExistingRemainder."Qty. to Receive" := RemainingQty;
            ExistingRemainder."Original Qty. to Receive" := ReceiveLine."Original Qty. to Receive";
            ExistingRemainder.Modify(true);
            exit;
        end;

        MaxReceiveLine.Reset();
        MaxReceiveLine.SetRange("Document No.", ReceiveLine."Document No.");
        if MaxReceiveLine.FindLast() then
            NextLineNo := MaxReceiveLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewReceiveLine.Init();
        NewReceiveLine."Document No." := ReceiveLine."Document No.";
        NewReceiveLine."Line No." := NextLineNo;
        NewReceiveLine."Parent Line No." := ParentLineNo;
        NewReceiveLine."Purchase Order No." := ReceiveLine."Purchase Order No.";
        NewReceiveLine."Purchase Line No." := ReceiveLine."Purchase Line No.";
        NewReceiveLine."Item No." := ReceiveLine."Item No.";
        NewReceiveLine."Expected Item No." := ReceiveLine."Expected Item No.";
        NewReceiveLine.Description := ReceiveLine.Description;
        NewReceiveLine."Variant Code" := ReceiveLine."Variant Code";
        NewReceiveLine."Location Code" := ReceiveLine."Location Code";
        NewReceiveLine."Assigned User ID" := ReceiveLine."Assigned User ID";
        NewReceiveLine.Quantity := ReceiveLine.Quantity;
        NewReceiveLine."Qty. to Receive" := RemainingQty;
        NewReceiveLine."Original Qty. to Receive" := ReceiveLine."Original Qty. to Receive";
        NewReceiveLine."Qty. Received" := 0;
        NewReceiveLine."ASN Expected Qty." := ReceiveLine."ASN Expected Qty.";
        NewReceiveLine."ASN Match" := false;
        NewReceiveLine.Alert := 'Remaining quantity line auto-created.';
        NewReceiveLine.Status := NewReceiveLine.Status::Open;
        NewReceiveLine."Lot Split Line" := true;
        NewReceiveLine."Auto-Created Remainder" := true;
        NewReceiveLine.Insert(true);

        LogActivity(ReceiveLine."Document No.", NewReceiveLine."Line No.", ReceiveLine."Purchase Order No.",
          ReceiveLine."Purchase Line No.", ReceiveLine."Item No.", '', 0, 'AUTO_REMAINDER',
          StrSubstNo('Auto-created remainder line for qty %1', RemainingQty), false, '');
    end;

    local procedure ValidateSplitTotals(CurrentReceiveLine: Record "NAVT PO Receive Line")
    var
        ReceiveLine: Record "NAVT PO Receive Line";
        TotalReceived: Decimal;
        ParentLineNo: Integer;
    begin
        if CurrentReceiveLine."Parent Line No." <> 0 then
            ParentLineNo := CurrentReceiveLine."Parent Line No."
        else
            ParentLineNo := CurrentReceiveLine."Line No.";

        ReceiveLine.Reset();
        ReceiveLine.SetRange("Document No.", CurrentReceiveLine."Document No.");
        ReceiveLine.SetRange("Purchase Line No.", CurrentReceiveLine."Purchase Line No.");
        ReceiveLine.SetRange("Parent Line No.", ParentLineNo);

        if ReceiveLine.FindSet() then
            repeat
                TotalReceived += ReceiveLine."Qty. Received";
            until ReceiveLine.Next() = 0;

        if TotalReceived > CurrentReceiveLine."Original Qty. to Receive" then
            Error(
              'Total received quantity for item %1 on purchase line %2 is %3, which exceeds allowed quantity %4.',
              CurrentReceiveLine."Item No.",
              CurrentReceiveLine."Purchase Line No.",
              TotalReceived,
              CurrentReceiveLine."Original Qty. to Receive");
    end;

    local procedure UpdateASNMatch(var ReceiveLine: Record "NAVT PO Receive Line")
    var
        TotalReceived: Decimal;
        WorkReceiveLine: Record "NAVT PO Receive Line";
    begin
        TotalReceived := 0;

        WorkReceiveLine.Reset();
        WorkReceiveLine.SetRange("Document No.", ReceiveLine."Document No.");
        WorkReceiveLine.SetRange("Purchase Line No.", ReceiveLine."Purchase Line No.");

        if WorkReceiveLine.FindSet() then
            repeat
                TotalReceived += WorkReceiveLine."Qty. Received";
            until WorkReceiveLine.Next() = 0;

        if ReceiveLine."ASN Expected Qty." = 0 then
            ReceiveLine."ASN Match" := false
        else
            ReceiveLine."ASN Match" := (TotalReceived = ReceiveLine."ASN Expected Qty.");

        if (ReceiveLine."ASN Expected Qty." <> 0) and (not ReceiveLine."ASN Match") then
            ReceiveLine.Alert := CopyStr(
              StrSubstNo('ASN mismatch. Expected %1, received %2.',
              ReceiveLine."ASN Expected Qty.", TotalReceived),
              1, MaxStrLen(ReceiveLine.Alert));
    end;

    local procedure GetASNExpectedQty(ASNNo: Code[50]; PurchaseOrderNo: Code[20]; PurchaseLineNo: Integer): Decimal
    var
        ASNLine: Record "NAVT ASN Staging Line";
        QtyExpected: Decimal;
    begin
        if ASNNo = '' then
            exit(0);

        ASNLine.Reset();
        ASNLine.SetRange("ASN No.", ASNNo);
        ASNLine.SetRange("Purchase Order No.", PurchaseOrderNo);
        ASNLine.SetRange("Purchase Line No.", PurchaseLineNo);

        if ASNLine.FindSet() then
            repeat
                QtyExpected += ASNLine.Quantity;
            until ASNLine.Next() = 0;

        exit(QtyExpected);
    end;

    local procedure BuildLotSummary(DocumentNo: Code[50]; PurchaseLineNo: Integer): Text[250]
    var
        ReceiveLine: Record "NAVT PO Receive Line";
        LotSummary: Text[250];
        NextText: Text[100];
    begin
        Clear(LotSummary);

        ReceiveLine.Reset();
        ReceiveLine.SetRange("Document No.", DocumentNo);
        ReceiveLine.SetRange("Purchase Line No.", PurchaseLineNo);
        ReceiveLine.SetFilter("Qty. Received", '>0');

        if ReceiveLine.FindSet() then
            repeat
                if ReceiveLine."Lot No." <> '' then begin
                    NextText := StrSubstNo('%1(%2)', ReceiveLine."Lot No.", Format(ReceiveLine."Qty. Received"));

                    if LotSummary = '' then
                        LotSummary := CopyStr(NextText, 1, MaxStrLen(LotSummary))
                    else
                        LotSummary := CopyStr(LotSummary + ', ' + NextText, 1, MaxStrLen(LotSummary));
                end;
            until ReceiveLine.Next() = 0;

        exit(LotSummary);
    end;

    local procedure ItemRequiresLotTracking(ItemNo: Code[20]): Boolean
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit(false);

        exit(Item."Item Tracking Code" <> '');
    end;

    local procedure LotValidForItem(ItemNo: Code[20]; LotNo: Code[50]; var ExistingQty: Decimal; var LotExpDate: Date): Boolean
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

    local procedure EnforceAssignment(DocumentNo: Code[50])
    var
        ReceiveHeader: Record "NAVT PO Receive Header";
    begin
        if not ReceiveHeader.Get(DocumentNo) then
            exit;

        if ReceiveHeader."Assigned User ID" = '' then
            exit;

        if ReceiveHeader."Assigned User ID" <> UserId then
            Error('This receive document is assigned to %1. You cannot receive this order.', ReceiveHeader."Assigned User ID");
    end;

    local procedure LogActivity(DocumentNo: Code[50]; LineNo: Integer; PurchaseOrderNo: Code[20]; PurchaseLineNo: Integer; ItemNo: Code[20]; LotNo: Code[50]; QtyReceived: Decimal; ActionTxt: Text[100]; DetailsTxt: Text[250]; ErrorFlag: Boolean; ErrorMessage: Text[250])
    var
        LogEntry: Record "NAVT PO Receive Activity Log";
    begin
        LogEntry.Init();
        LogEntry."Document No." := DocumentNo;
        LogEntry."Line No." := LineNo;
        LogEntry."User ID" := UserId;
        LogEntry."Activity Date-Time" := CurrentDateTime;
        LogEntry.Action := ActionTxt;
        LogEntry.Details := DetailsTxt;
        LogEntry."Purchase Order No." := PurchaseOrderNo;
        LogEntry."Purchase Line No." := PurchaseLineNo;
        LogEntry."Item No." := ItemNo;
        LogEntry."Lot No." := LotNo;
        LogEntry."Qty. Received" := QtyReceived;
        LogEntry."Error Flag" := ErrorFlag;
        LogEntry."Error Message" := ErrorMessage;
        LogEntry.Insert(true);
    end;
}