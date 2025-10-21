report 50048 "Create PO From Req Wks" //50048
{
    Caption = 'Create PO From Req Wks';
    UsageCategory = Tasks;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(ReqLine; "Requisition Line")
        {
            RequestFilterFields = "Worksheet Template Name", "Journal Batch Name", "Vendor No.", "Location Code", "Due Date";

            trigger OnAfterGetRecord()
            begin
                ProcessReqLine(ReqLine);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field(DryRun; DryRun)
                    {
                        ApplicationArea = All;
                        Caption = 'Dry Run (no creation)';
                        ToolTip = 'Simulate and show a summary only; no Purchase Orders will be created.';
                    }
                    field(OnlyTypeItem; OnlyTypeItem)
                    {
                        ApplicationArea = All;
                        Caption = 'Only Type = Item';
                        ToolTip = 'Skip requisition lines where Type is not Item.';
                    }
                    field(OnlyPositiveQty; OnlyPositiveQty)
                    {
                        ApplicationArea = All;
                        Caption = 'Only Quantity > 0';
                        ToolTip = 'Skip lines where the Quantity is not greater than zero.';
                    }
                    field(RequireVendor; RequireVendor)
                    {
                        ApplicationArea = All;
                        Caption = 'Require Vendor No.';
                        ToolTip = 'Skip lines that do not have a Vendor No. set.';
                    }
                    field(UseDueDateAsExpectedReceipt; UseDueDateAsExpectedReceipt)
                    {
                        ApplicationArea = All;
                        Caption = 'Set Expected Receipt Date from Due Date';
                        ToolTip = 'If enabled, the PO line Expected Receipt Date is set from the requisition line Due Date.';
                    }
                }
            }
        }
        actions { }
    }

    trigger OnInitReport()
    begin
        // Set default checkbox values BEFORE the Request Page opens
        OnlyTypeItem := true;
        OnlyPositiveQty := true;
        RequireVendor := true;
        UseDueDateAsExpectedReceipt := true;
    end;

    trigger OnPreReport()
    begin
        // Reset counters and dictionary right before processing
        POsCreated := 0;
        LinesCreated := 0;
        SkippedLines := 0;
        CreatedOrderNos := '';
        Clear(VendorToPO); // <— use procedure Clear(..), not VendorToPO.Clear()
    end;

    trigger OnPostReport()
    begin
        Message(SummaryLbl, POsCreated, LinesCreated, SkippedLines, CreatedOrderNos);
    end;

    var
        // Summary
        POsCreated: Integer;
        LinesCreated: Integer;
        SkippedLines: Integer;
        CreatedOrderNos: Text;

        // Options (defaults set in OnInitReport)
        DryRun: Boolean;
        OnlyTypeItem: Boolean;
        OnlyPositiveQty: Boolean;
        RequireVendor: Boolean;
        UseDueDateAsExpectedReceipt: Boolean;

        // Working records
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        Vendor: Record Vendor;

        // Vendor -> PO No. (per run)
        VendorToPO: Dictionary of [Text, Text];

        // Labels
        SummaryLbl: Label 'Create PO From Req Wks finished.\nPOs created: %1\nLines created: %2\nLines skipped: %3\nOrder Nos: %4',
            Comment = 'Summary of created purchase orders and lines.';

    local procedure ProcessReqLine(var RL: Record "Requisition Line")
    var
        PONo: Text;
    begin
        // Guards
        if OnlyTypeItem and (RL.Type <> RL.Type::Item) then begin
            SkippedLines += 1;
            exit;
        end;

        if OnlyPositiveQty and (RL.Quantity <= 0) then begin
            SkippedLines += 1;
            exit;
        end;

        if RequireVendor and (RL."Vendor No." = '') then begin
            SkippedLines += 1;
            exit;
        end;

        // Get or create PO for this vendor
        PONo := GetOrCreatePOForVendor(RL."Vendor No.");
        if PONo = '' then begin
            SkippedLines += 1;
            exit;
        end;

        if DryRun then begin
            LinesCreated += 1;
            exit;
        end;

        // Create purchase line
        Clear(PurchLine);
        PurchLine.Init();
        PurchLine.Validate("Document Type", PurchLine."Document Type"::Order);
        PurchLine.Validate("Document No.", PONo);

        // Type and No.
        if RL.Type = RL.Type::Item then begin
            PurchLine.Validate(Type, PurchLine.Type::Item);
            PurchLine.Validate("No.", RL."No.");
        end else begin
            SkippedLines += 1;
            exit;
        end;

        // Descriptions and attributes
        if RL.Description <> '' then
            PurchLine.Description := RL.Description;

        if RL."Variant Code" <> '' then
            PurchLine.Validate("Variant Code", RL."Variant Code");

        if RL."Unit of Measure Code" <> '' then
            PurchLine.Validate("Unit of Measure Code", RL."Unit of Measure Code");

        if RL."Location Code" <> '' then
            PurchLine.Validate("Location Code", RL."Location Code");

        // Quantity
        PurchLine.Validate(Quantity, RL.Quantity);

        // Dates
        if UseDueDateAsExpectedReceipt and (RL."Due Date" <> 0D) then
            PurchLine.Validate("Expected Receipt Date", RL."Due Date");

        PurchLine.Insert(true);
        LinesCreated += 1;
    end;

    local procedure GetOrCreatePOForVendor(VendorNo: Code[20]) PONo: Text
    var
        ExistingNo: Text;
    begin
        // Return existing PO if already created in this run
        if VendorToPO.Get(Format(VendorNo), ExistingNo) then
            exit(ExistingNo);

        if DryRun then begin
            // mint a fake number in dry-run and track it
            ExistingNo := StrSubstNo('DRY-%1', CopyStr(VendorNo, 1, 10));
            if not VendorToPO.ContainsKey(Format(VendorNo)) then begin
                VendorToPO.Add(Format(VendorNo), ExistingNo);
                POsCreated += 1;
                AppendOrderNoToSummary(ExistingNo);
            end;
            exit(ExistingNo);
        end;

        // Create new purchase header
        if not Vendor.Get(VendorNo) then
            exit(''); // vendor missing

        Clear(PurchHeader);
        PurchHeader.Init();
        PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Order);
        PurchHeader.Validate("Buy-from Vendor No.", Vendor."No.");
        PurchHeader.Validate("Document Date", WorkDate());
        PurchHeader.Validate("Posting Date", WorkDate());
        PurchHeader.Insert(true);

        ExistingNo := PurchHeader."No.";

        // Track for this vendor
        if not VendorToPO.ContainsKey(Format(VendorNo)) then begin
            VendorToPO.Add(Format(VendorNo), ExistingNo);
            POsCreated += 1;
            AppendOrderNoToSummary(ExistingNo);
        end;

        exit(ExistingNo);
    end;

    local procedure AppendOrderNoToSummary(NewNo: Text)
    begin
        if CreatedOrderNos = '' then
            CreatedOrderNos := NewNo
        else
            CreatedOrderNos := CreatedOrderNos + ', ' + NewNo;
    end;
}