codeunit 50438 "NAVT Pick Management"
{
    procedure CreatePickFromSalesOrder(SalesHeader: Record "Sales Header"): Record "NAVT Pick Header"
    var
        PickHeader: Record "NAVT Pick Header";
    begin
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);

        PickHeader.Init();
        PickHeader."No." := CopyStr(Format(CreateGuid()), 1, 50);
        PickHeader."Sales Order No." := SalesHeader."No.";
        PickHeader."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
        PickHeader."Assigned User ID" := '';
        PickHeader.Status := PickHeader.Status::Open;
        PickHeader."Location Code" := SalesHeader."Location Code";
        PickHeader."Created Date-Time" := CurrentDateTime;
        PickHeader."Created By" := UserId;
        PickHeader.Insert(true);

        LogActivity(PickHeader."No.", 0, SalesHeader."No.", 0, '', '', 0, 'CREATE',
          StrSubstNo('Pick created from sales order %1', SalesHeader."No."), false, '');

        exit(PickHeader);
    end;

    procedure LoadOrderLines(PickHeader: Record "NAVT Pick Header")
    var
        SalesLine: Record "Sales Line";
        PickLine: Record "NAVT Pick Line";
        NextLineNo: Integer;
        QtyToPick: Decimal;
    begin
        PickLine.SetRange("Document No.", PickHeader."No.");
        PickLine.DeleteAll();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", PickHeader."Sales Order No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);

        if SalesLine.FindSet() then begin
            NextLineNo := 10000;
            repeat
                if SalesLine.Quantity <> 0 then begin
                    QtyToPick := SalesLine.Quantity - SalesLine."NAVT Picked Qty.";

                    if QtyToPick > 0 then begin
                        PickLine.Init();
                        PickLine."Document No." := PickHeader."No.";
                        PickLine."Line No." := NextLineNo;
                        PickLine."Parent Line No." := NextLineNo;
                        PickLine."Sales Order No." := SalesLine."Document No.";
                        PickLine."Sales Line No." := SalesLine."Line No.";
                        PickLine."Item No." := SalesLine."No.";
                        PickLine."Expected Item No." := SalesLine."No.";
                        PickLine.Description := SalesLine.Description;
                        PickLine."Variant Code" := SalesLine."Variant Code";
                        PickLine."Location Code" := SalesLine."Location Code";
                        PickLine."Assigned User ID" := PickHeader."Assigned User ID";
                        PickLine.Quantity := SalesLine.Quantity;
                        PickLine."Qty. to Pick" := QtyToPick;
                        PickLine."Original Qty. to Pick" := QtyToPick;
                        PickLine."Qty. Picked" := 0;
                        PickLine."Available Qty." := GetAvailableInventory(
                            SalesLine."No.",
                            SalesLine."Variant Code",
                            SalesLine."Location Code");
                        PickLine.Status := PickLine.Status::Open;
                        PickLine."Lot Split Line" := false;
                        PickLine."Lot Summary" := '';
                        PickLine.Alert := '';
                        PickLine.Expired := false;
                        PickLine."Short-Dated" := false;
                        PickLine."Customer Shelf Life Days" := 0;
                        PickLine."Days Upon Shipment" := 0;
                        PickLine."Manager Override Required" := false;
                        PickLine."Manager Override Approved" := false;
                        PickLine.Insert(true);

                        NextLineNo += 10000;
                    end;
                end;
            until SalesLine.Next() = 0;
        end;

        LogActivity(PickHeader."No.", 0, PickHeader."Sales Order No.", 0, '', '', 0, 'LOAD_LINES',
          'Order lines loaded into pick document', false, '');
    end;

    procedure ValidatePickLine(var PickLine: Record "NAVT Pick Line")
    var
        LotExpDate: Date;
        DaysRemaining: Integer;
        LotExists: Boolean;
        LotQtyAvail: Decimal;
        AlertText: Text[250];
    begin
        EnforceAssignment(PickLine."Document No.");

        PickLine."Validation Message" := '';
        PickLine.Alert := '';
        PickLine.Expired := false;
        PickLine."Short-Dated" := false;
        PickLine."Lot Expiration Date" := 0D;
        PickLine."Shelf Life Days Remaining" := 0;
        PickLine."Days Upon Shipment" := 0;
        PickLine."Manager Override Required" := false;

        if PickLine."Expected Item No." <> '' then
            if PickLine."Item No." <> PickLine."Expected Item No." then begin
                AlertText := StrSubstNo('Wrong item. Expected %1 but line contains %2.',
                  PickLine."Expected Item No.", PickLine."Item No.");
                PickLine.Alert := CopyStr(AlertText, 1, MaxStrLen(PickLine.Alert));
                PickLine."Validation Message" := PickLine.Alert;
                LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                  PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                  'WRONG_ITEM', AlertText, true, AlertText);
                Error(AlertText);
            end;

        if PickLine."Qty. Picked" < 0 then
            Error('Picked quantity cannot be negative.');

        if PickLine."Qty. Picked" > PickLine."Qty. to Pick" then
            Error('Picked quantity cannot be greater than Qty. to Pick on that split line.');

        PickLine."Available Qty." := GetAvailableInventory(PickLine."Item No.", PickLine."Variant Code", PickLine."Location Code");

        if PickLine."Qty. Picked" > PickLine."Available Qty." then
            Error(
              'Picked quantity %1 is greater than current available quantity %2 for item %3.',
              PickLine."Qty. Picked",
              PickLine."Available Qty.",
              PickLine."Item No.");

        if ItemRequiresLotTracking(PickLine."Item No.") then
            if PickLine."Qty. Picked" > 0 then
                if PickLine."Lot No." = '' then
                    Error('Lot No. is required for item %1.', PickLine."Item No.");

        if PickLine."Lot No." <> '' then begin
            LotExists := LotExistsForItemLocation(
                PickLine."Item No.",
                PickLine."Lot No.",
                PickLine."Location Code",
                PickLine."Variant Code",
                LotQtyAvail,
                LotExpDate);

            if not LotExists then begin
                AlertText := StrSubstNo('Wrong lot. Lot %1 is not available for item %2 at location %3.',
                  PickLine."Lot No.", PickLine."Item No.", PickLine."Location Code");
                PickLine.Alert := CopyStr(AlertText, 1, MaxStrLen(PickLine.Alert));
                PickLine."Validation Message" := PickLine.Alert;
                LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                  PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                  'WRONG_LOT', AlertText, true, AlertText);
                Error(AlertText);
            end;

            if PickLine."Qty. Picked" > LotQtyAvail then
                Error(
                  'Picked quantity %1 exceeds available quantity %2 for lot %3.',
                  PickLine."Qty. Picked",
                  LotQtyAvail,
                  PickLine."Lot No.");

            PickLine."Lot Expiration Date" := LotExpDate;

            if LotExpDate <> 0D then begin
                DaysRemaining := LotExpDate - Today;
                PickLine."Shelf Life Days Remaining" := DaysRemaining;
                PickLine."Days Upon Shipment" := DaysRemaining;

                if DaysRemaining < 0 then begin
                    PickLine.Expired := true;
                    AlertText := StrSubstNo('Lot %1 is expired as of %2.', PickLine."Lot No.", Format(LotExpDate));
                    PickLine.Alert := CopyStr(AlertText, 1, MaxStrLen(PickLine.Alert));
                    PickLine."Validation Message" := PickLine.Alert;
                    LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                      PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                      'EXPIRED_LOT', AlertText, true, AlertText);
                    Error(AlertText);
                end;

                if (PickLine."Customer Shelf Life Days" > 0) and (DaysRemaining < PickLine."Customer Shelf Life Days") then begin
                    PickLine."Short-Dated" := true;
                    PickLine."Manager Override Required" := true;
                    AlertText := StrSubstNo(
                      'Lot %1 has %2 days remaining, below customer requirement of %3 days. Manager override required.',
                      PickLine."Lot No.", DaysRemaining, PickLine."Customer Shelf Life Days");
                    PickLine.Alert := CopyStr(AlertText, 1, MaxStrLen(PickLine.Alert));
                    PickLine."Validation Message" := PickLine.Alert;

                    if not PickLine."Manager Override Approved" then begin
                        LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                          PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                          'OVERRIDE_REQUIRED', AlertText, true, AlertText);
                        Error(AlertText);
                    end;
                end else
                    if DaysRemaining < 30 then begin
                        PickLine."Short-Dated" := true;
                        AlertText := StrSubstNo('Lot %1 is short-dated with %2 days remaining.',
                          PickLine."Lot No.", DaysRemaining);
                        PickLine.Alert := CopyStr(AlertText, 1, MaxStrLen(PickLine.Alert));
                        PickLine."Validation Message" := PickLine.Alert;

                        LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                          PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                          'SHORT_DATED_LOT', AlertText, false, '');
                    end;
            end;
        end;

        ValidateSplitTotals(PickLine);

        if PickLine."Qty. Picked" = 0 then
            PickLine.Status := PickLine.Status::Open
        else
            if PickLine."Qty. Picked" < PickLine."Qty. to Pick" then
                PickLine.Status := PickLine.Status::"In Progress"
            else
                PickLine.Status := PickLine.Status::Completed;

        PickLine."Picked By User ID" := UserId;
        PickLine."Last Updated Date-Time" := CurrentDateTime;
        PickLine.Modify(true);

        AutoCreateRemainderLine(PickLine);

        LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
          PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
          'VALIDATE_LINE',
          StrSubstNo('Validated item %1, qty picked %2, lot %3',
          PickLine."Item No.", PickLine."Qty. Picked", PickLine."Lot No."), false, '');
    end;

    procedure ValidateDocument(DocumentNo: Code[50])
    var
        PickLine: Record "NAVT Pick Line";
    begin
        PickLine.SetRange("Document No.", DocumentNo);
        if PickLine.FindSet() then
            repeat
                ValidatePickLine(PickLine);
            until PickLine.Next() = 0;

        LogActivity(DocumentNo, 0, '', 0, '', '', 0, 'VALIDATE_DOC', 'Full pick document validated', false, '');
    end;

    procedure WriteBackToSalesOrder(DocumentNo: Code[50])
    var
        PickHeader: Record "NAVT Pick Header";
        PickLine: Record "NAVT Pick Line";
        SalesLine: Record "Sales Line";
        WorkPickLine: Record "NAVT Pick Line";
        LastSalesLineNo: Integer;
        TotalPicked: Decimal;
        QtyRequired: Decimal;
        LotSummary: Text[250];
        AnyPicked: Boolean;
    begin
        PickHeader.Get(DocumentNo);

        LastSalesLineNo := 0;

        PickLine.Reset();
        PickLine.SetCurrentKey("Document No.", "Sales Line No.");
        PickLine.SetRange("Document No.", DocumentNo);

        if PickLine.FindSet() then
            repeat
                if PickLine."Sales Line No." <> LastSalesLineNo then begin
                    LastSalesLineNo := PickLine."Sales Line No.";

                    SalesLine.Reset();
                    SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                    SalesLine.SetRange("Document No.", PickLine."Sales Order No.");
                    SalesLine.SetRange("Line No.", PickLine."Sales Line No.");

                    if SalesLine.FindFirst() then begin
                        TotalPicked := 0;

                        WorkPickLine.Reset();
                        WorkPickLine.SetRange("Document No.", DocumentNo);
                        WorkPickLine.SetRange("Sales Line No.", PickLine."Sales Line No.");

                        if WorkPickLine.FindSet() then
                            repeat
                                TotalPicked += WorkPickLine."Qty. Picked";
                            until WorkPickLine.Next() = 0;

                        LotSummary := BuildLotSummary(DocumentNo, PickLine."Sales Line No.");
                        QtyRequired := SalesLine.Quantity;

                        if TotalPicked > 0 then begin
                            AnyPicked := true;

                            SalesLine."NAVT Picked Qty." := TotalPicked;
                            SalesLine."NAVT Picker User ID" := UserId;
                            SalesLine."NAVT Current Pick No." := DocumentNo;
                            SalesLine."NAVT Pick Lot No." := CopyStr(LotSummary, 1, MaxStrLen(SalesLine."NAVT Pick Lot No."));

                            if TotalPicked >= QtyRequired then
                                SalesLine."NAVT Picking Status" := SalesLine."NAVT Picking Status"::Completed
                            else
                                SalesLine."NAVT Picking Status" := SalesLine."NAVT Picking Status"::"In Progress";

                            SalesLine.Modify(true);
                        end;
                    end;
                end;
            until PickLine.Next() = 0;

        if not AnyPicked then
            Error('There is nothing to write back. No quantities have been picked.');

        PickHeader.Status := PickHeader.Status::Completed;
        PickHeader."Completed Date-Time" := CurrentDateTime;
        PickHeader.Modify(true);

        LogActivity(DocumentNo, 0, PickHeader."Sales Order No.", 0, '', '', 0, 'WRITE_BACK',
          'Picked quantities written back to sales order', false, '');

        Message('Pick document %1 has been written back to sales order %2.', DocumentNo, PickHeader."Sales Order No.");
    end;

    procedure AssignPickToUser(var PickHeader: Record "NAVT Pick Header"; NewUserId: Code[50])
    var
        PickLine: Record "NAVT Pick Line";
    begin
        if PickHeader."Assigned User ID" <> '' then
            if PickHeader."Assigned User ID" <> NewUserId then
                Error('This pick is already assigned to %1.', PickHeader."Assigned User ID");

        PickHeader."Assigned User ID" := NewUserId;
        if PickHeader."Started Date-Time" = 0DT then
            PickHeader."Started Date-Time" := CurrentDateTime;
        PickHeader.Status := PickHeader.Status::"In Progress";
        PickHeader.Modify(true);

        PickLine.Reset();
        PickLine.SetRange("Document No.", PickHeader."No.");
        if PickLine.FindSet() then
            repeat
                PickLine."Assigned User ID" := NewUserId;
                PickLine.Modify(true);
            until PickLine.Next() = 0;

        LogActivity(PickHeader."No.", 0, PickHeader."Sales Order No.", 0, '', '', 0, 'ASSIGN',
          StrSubstNo('Assigned to user %1', NewUserId), false, '');
    end;

    procedure ApproveOverrideForDocument(DocumentNo: Code[50])
    var
        PickLine: Record "NAVT Pick Line";
    begin
        PickLine.Reset();
        PickLine.SetRange("Document No.", DocumentNo);
        PickLine.SetRange("Manager Override Required", true);

        if PickLine.FindSet() then
            repeat
                PickLine."Manager Override Approved" := true;
                PickLine."Manager Override By" := UserId;
                PickLine."Manager Override Date-Time" := CurrentDateTime;
                if PickLine."Manager Override Reason" = '' then
                    PickLine."Manager Override Reason" := 'Approved from Pick Card';
                PickLine.Modify(true);

                LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
                  PickLine."Item No.", PickLine."Lot No.", PickLine."Qty. Picked",
                  'OVERRIDE_APPROVED', 'Shelf-life override approved', false, '');
            until PickLine.Next() = 0;
    end;

    procedure RemovePickLine(var PickLine: Record "NAVT Pick Line")
    begin
        EnforceAssignment(PickLine."Document No.");

        if PickLine."Qty. Picked" <> 0 then
            Error('You cannot remove a line that already has picked quantity.');

        LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
          PickLine."Item No.", PickLine."Lot No.", 0, 'REMOVE_LINE', 'Pick line removed', false, '');

        PickLine.Delete(true);
    end;

    procedure ShowAvailability(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    var
        Buffer: Record "NAVT Pick Avail. Buffer";
        ItemLedgEntry: Record "Item Ledger Entry";
        EntryNo: Integer;
    begin
        Buffer.Reset();
        Buffer.SetRange("Session ID", SessionId());
        Buffer.DeleteAll();

        EntryNo := 0;
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Item No.", ItemNo);
        ItemLedgEntry.SetRange(Open, true);
        ItemLedgEntry.SetFilter("Remaining Quantity", '>0');

        if VariantCode <> '' then
            ItemLedgEntry.SetRange("Variant Code", VariantCode);

        if LocationCode <> '' then
            ItemLedgEntry.SetRange("Location Code", LocationCode);

        if ItemLedgEntry.FindSet() then
            repeat
                EntryNo += 1;
                Buffer.Init();
                Buffer."Session ID" := SessionId();
                Buffer."Entry No." := EntryNo;
                Buffer."User ID" := UserId;
                Buffer."Item No." := ItemLedgEntry."Item No.";
                Buffer."Variant Code" := ItemLedgEntry."Variant Code";
                Buffer."Location Code" := ItemLedgEntry."Location Code";
                Buffer."Bin Code" := '';
                Buffer."Lot No." := ItemLedgEntry."Lot No.";
                Buffer."Expiration Date" := ItemLedgEntry."Expiration Date";
                Buffer."Available Qty." := ItemLedgEntry."Remaining Quantity";
                Buffer.Insert(true);
            until ItemLedgEntry.Next() = 0;

        Buffer.Reset();
        Buffer.SetRange("Session ID", SessionId());
        Page.Run(Page::"NAVT Pick Availability", Buffer);
    end;

    procedure SplitLineByLot(var PickLine: Record "NAVT Pick Line")
    var
        NewPickLine: Record "NAVT Pick Line";
        ExistingPickLine: Record "NAVT Pick Line";
        NextLineNo: Integer;
    begin
        EnforceAssignment(PickLine."Document No.");

        PickLine.TestField("Document No.");
        PickLine.TestField("Sales Line No.");

        ExistingPickLine.Reset();
        ExistingPickLine.SetRange("Document No.", PickLine."Document No.");
        if ExistingPickLine.FindLast() then
            NextLineNo := ExistingPickLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewPickLine.Init();
        NewPickLine."Document No." := PickLine."Document No.";
        NewPickLine."Line No." := NextLineNo;

        if PickLine."Parent Line No." <> 0 then
            NewPickLine."Parent Line No." := PickLine."Parent Line No."
        else
            NewPickLine."Parent Line No." := PickLine."Line No.";

        NewPickLine."Sales Order No." := PickLine."Sales Order No.";
        NewPickLine."Sales Line No." := PickLine."Sales Line No.";
        NewPickLine."Item No." := PickLine."Item No.";
        NewPickLine."Expected Item No." := PickLine."Expected Item No.";
        NewPickLine.Description := PickLine.Description;
        NewPickLine."Variant Code" := PickLine."Variant Code";
        NewPickLine."Location Code" := PickLine."Location Code";
        NewPickLine."Bin Code" := PickLine."Bin Code";
        NewPickLine."Assigned User ID" := PickLine."Assigned User ID";
        NewPickLine.Quantity := PickLine.Quantity;
        NewPickLine."Qty. to Pick" := PickLine."Qty. to Pick";
        NewPickLine."Original Qty. to Pick" := PickLine."Original Qty. to Pick";
        NewPickLine."Qty. Picked" := 0;
        NewPickLine."Available Qty." := GetAvailableInventory(
            PickLine."Item No.",
            PickLine."Variant Code",
            PickLine."Location Code");
        NewPickLine."Lot No." := '';
        NewPickLine.Status := NewPickLine.Status::Open;
        NewPickLine."Lot Split Line" := true;
        NewPickLine."Lot Summary" := '';
        NewPickLine.Alert := '';
        NewPickLine.Expired := false;
        NewPickLine."Short-Dated" := false;
        NewPickLine."Auto-Created Remainder" := false;
        NewPickLine."Customer Shelf Life Days" := PickLine."Customer Shelf Life Days";
        NewPickLine."Days Upon Shipment" := 0;
        NewPickLine."Manager Override Required" := false;
        NewPickLine."Manager Override Approved" := false;
        NewPickLine.Insert(true);

        LogActivity(PickLine."Document No.", PickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
          PickLine."Item No.", '', 0, 'SPLIT_LINE',
          StrSubstNo('Created split lot line %1 for sales line %2', NewPickLine."Line No.", PickLine."Sales Line No."),
          false, '');
    end;

    local procedure AutoCreateRemainderLine(PickLine: Record "NAVT Pick Line")
    var
        ExistingRemainder: Record "NAVT Pick Line";
        NewPickLine: Record "NAVT Pick Line";
        MaxPickLine: Record "NAVT Pick Line";
        NextLineNo: Integer;
        RemainingQty: Decimal;
        ParentLineNo: Integer;
        TotalPicked: Decimal;
        WorkPickLine: Record "NAVT Pick Line";
    begin
        if PickLine."Qty. Picked" <= 0 then
            exit;

        if PickLine."Parent Line No." <> 0 then
            ParentLineNo := PickLine."Parent Line No."
        else
            ParentLineNo := PickLine."Line No.";

        WorkPickLine.Reset();
        WorkPickLine.SetRange("Document No.", PickLine."Document No.");
        WorkPickLine.SetRange("Sales Line No.", PickLine."Sales Line No.");
        WorkPickLine.SetRange("Parent Line No.", ParentLineNo);
        if WorkPickLine.FindSet() then
            repeat
                TotalPicked += WorkPickLine."Qty. Picked";
            until WorkPickLine.Next() = 0;

        RemainingQty := PickLine."Original Qty. to Pick" - TotalPicked;

        if RemainingQty <= 0 then
            exit;

        ExistingRemainder.Reset();
        ExistingRemainder.SetRange("Document No.", PickLine."Document No.");
        ExistingRemainder.SetRange("Sales Line No.", PickLine."Sales Line No.");
        ExistingRemainder.SetRange("Parent Line No.", ParentLineNo);
        ExistingRemainder.SetRange("Auto-Created Remainder", true);
        ExistingRemainder.SetRange("Qty. Picked", 0);

        if ExistingRemainder.FindFirst() then begin
            ExistingRemainder."Qty. to Pick" := RemainingQty;
            ExistingRemainder."Original Qty. to Pick" := PickLine."Original Qty. to Pick";
            ExistingRemainder.Modify(true);
            exit;
        end;

        MaxPickLine.Reset();
        MaxPickLine.SetRange("Document No.", PickLine."Document No.");
        if MaxPickLine.FindLast() then
            NextLineNo := MaxPickLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewPickLine.Init();
        NewPickLine."Document No." := PickLine."Document No.";
        NewPickLine."Line No." := NextLineNo;
        NewPickLine."Parent Line No." := ParentLineNo;
        NewPickLine."Sales Order No." := PickLine."Sales Order No.";
        NewPickLine."Sales Line No." := PickLine."Sales Line No.";
        NewPickLine."Item No." := PickLine."Item No.";
        NewPickLine."Expected Item No." := PickLine."Expected Item No.";
        NewPickLine.Description := PickLine.Description;
        NewPickLine."Variant Code" := PickLine."Variant Code";
        NewPickLine."Location Code" := PickLine."Location Code";
        NewPickLine."Assigned User ID" := PickLine."Assigned User ID";
        NewPickLine.Quantity := PickLine.Quantity;
        NewPickLine."Qty. to Pick" := RemainingQty;
        NewPickLine."Original Qty. to Pick" := PickLine."Original Qty. to Pick";
        NewPickLine."Qty. Picked" := 0;
        NewPickLine."Available Qty." := GetAvailableInventory(PickLine."Item No.", PickLine."Variant Code", PickLine."Location Code");
        NewPickLine.Status := NewPickLine.Status::Open;
        NewPickLine."Lot Split Line" := true;
        NewPickLine."Auto-Created Remainder" := true;
        NewPickLine."Customer Shelf Life Days" := PickLine."Customer Shelf Life Days";
        NewPickLine.Alert := 'Remaining quantity line auto-created.';
        NewPickLine.Insert(true);

        LogActivity(PickLine."Document No.", NewPickLine."Line No.", PickLine."Sales Order No.", PickLine."Sales Line No.",
          PickLine."Item No.", '', 0, 'AUTO_REMAINDER',
          StrSubstNo('Auto-created remainder line for qty %1', RemainingQty), false, '');
    end;

    local procedure GetAvailableInventory(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Decimal
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        QtyAvail: Decimal;
    begin
        QtyAvail := 0;

        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Item No.", ItemNo);
        ItemLedgEntry.SetRange(Open, true);
        ItemLedgEntry.SetFilter("Remaining Quantity", '>0');

        if VariantCode <> '' then
            ItemLedgEntry.SetRange("Variant Code", VariantCode);

        if LocationCode <> '' then
            ItemLedgEntry.SetRange("Location Code", LocationCode);

        if ItemLedgEntry.FindSet() then
            repeat
                QtyAvail += ItemLedgEntry."Remaining Quantity";
            until ItemLedgEntry.Next() = 0;

        exit(QtyAvail);
    end;

    local procedure ItemRequiresLotTracking(ItemNo: Code[20]): Boolean
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit(false);

        exit(Item."Item Tracking Code" <> '');
    end;

    local procedure ValidateSplitTotals(CurrentPickLine: Record "NAVT Pick Line")
    var
        PickLine: Record "NAVT Pick Line";
        TotalPicked: Decimal;
        ParentLineNo: Integer;
    begin
        if CurrentPickLine."Parent Line No." <> 0 then
            ParentLineNo := CurrentPickLine."Parent Line No."
        else
            ParentLineNo := CurrentPickLine."Line No.";

        PickLine.Reset();
        PickLine.SetRange("Document No.", CurrentPickLine."Document No.");
        PickLine.SetRange("Sales Line No.", CurrentPickLine."Sales Line No.");
        PickLine.SetRange("Parent Line No.", ParentLineNo);

        if PickLine.FindSet() then
            repeat
                TotalPicked += PickLine."Qty. Picked";
            until PickLine.Next() = 0;

        if TotalPicked > CurrentPickLine."Original Qty. to Pick" then
            Error(
              'Total picked quantity for item %1 on sales line %2 is %3, which exceeds allowed quantity %4.',
              CurrentPickLine."Item No.",
              CurrentPickLine."Sales Line No.",
              TotalPicked,
              CurrentPickLine."Original Qty. to Pick");
    end;

    local procedure BuildLotSummary(DocumentNo: Code[50]; SalesLineNo: Integer): Text[250]
    var
        PickLine: Record "NAVT Pick Line";
        LotSummary: Text[250];
        NextText: Text[100];
    begin
        Clear(LotSummary);

        PickLine.Reset();
        PickLine.SetRange("Document No.", DocumentNo);
        PickLine.SetRange("Sales Line No.", SalesLineNo);
        PickLine.SetFilter("Qty. Picked", '>0');

        if PickLine.FindSet() then
            repeat
                if PickLine."Lot No." <> '' then begin
                    NextText := StrSubstNo('%1(%2)', PickLine."Lot No.", Format(PickLine."Qty. Picked"));

                    if LotSummary = '' then
                        LotSummary := CopyStr(NextText, 1, MaxStrLen(LotSummary))
                    else
                        LotSummary := CopyStr(LotSummary + ', ' + NextText, 1, MaxStrLen(LotSummary));
                end;
            until PickLine.Next() = 0;

        exit(LotSummary);
    end;

    local procedure LotExistsForItemLocation(ItemNo: Code[20]; LotNo: Code[50]; LocationCode: Code[10]; VariantCode: Code[10]; var QtyAvail: Decimal; var LotExpDate: Date): Boolean
    var
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        Clear(QtyAvail);
        Clear(LotExpDate);

        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Item No.", ItemNo);
        ItemLedgEntry.SetRange("Lot No.", LotNo);
        ItemLedgEntry.SetRange(Open, true);
        ItemLedgEntry.SetFilter("Remaining Quantity", '>0');

        if LocationCode <> '' then
            ItemLedgEntry.SetRange("Location Code", LocationCode);

        if VariantCode <> '' then
            ItemLedgEntry.SetRange("Variant Code", VariantCode);

        if ItemLedgEntry.FindSet() then begin
            repeat
                QtyAvail += ItemLedgEntry."Remaining Quantity";

                if (LotExpDate = 0D) or
                   ((ItemLedgEntry."Expiration Date" <> 0D) and (ItemLedgEntry."Expiration Date" < LotExpDate))
                then
                    LotExpDate := ItemLedgEntry."Expiration Date";
            until ItemLedgEntry.Next() = 0;

            exit(QtyAvail > 0);
        end;

        exit(false);
    end;

    local procedure EnforceAssignment(DocumentNo: Code[50])
    var
        PickHeader: Record "NAVT Pick Header";
    begin
        if not PickHeader.Get(DocumentNo) then
            exit;

        if PickHeader."Assigned User ID" = '' then
            exit;

        if PickHeader."Assigned User ID" <> UserId then
            Error('This pick is assigned to %1. You cannot pick this order.', PickHeader."Assigned User ID");
    end;

    local procedure LogActivity(DocumentNo: Code[50]; LineNo: Integer; SalesOrderNo: Code[20]; SalesLineNo: Integer; ItemNo: Code[20]; LotNo: Code[50]; QtyPicked: Decimal; ActionTxt: Text[100]; DetailsTxt: Text[250]; ErrorFlag: Boolean; ErrorMessage: Text[250])
    var
        LogEntry: Record "NAVT Pick Activity Log";
    begin
        LogEntry.Init();
        LogEntry."Document No." := DocumentNo;
        LogEntry."Line No." := LineNo;
        LogEntry."User ID" := UserId;
        LogEntry."Activity Date-Time" := CurrentDateTime;
        LogEntry.Action := ActionTxt;
        LogEntry.Details := DetailsTxt;
        LogEntry."Sales Order No." := SalesOrderNo;
        LogEntry."Sales Line No." := SalesLineNo;
        LogEntry."Item No." := ItemNo;
        LogEntry."Lot No." := LotNo;
        LogEntry."Qty. Picked" := QtyPicked;
        LogEntry."Error Flag" := ErrorFlag;
        LogEntry."Error Message" := ErrorMessage;
        LogEntry.Insert(true);
    end;
}