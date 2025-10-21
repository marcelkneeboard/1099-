report 50049 "Create PO From Req Wks by Cust" //50049
{
    Caption = 'Create PO From Req Wks by Cust';
    UsageCategory = Tasks;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(ReqLine; "Requisition Line")
        {
            RequestFilterFields = "Worksheet Template Name", "Journal Batch Name", "Vendor No.", "Sell-to Customer No.", "Location Code", "Due Date";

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
                        ToolTip = 'Skip lines with non-positive Quantity.';
                    }
                    field(RequireVendor; RequireVendor)
                    {
                        ApplicationArea = All;
                        Caption = 'Require Vendor No.';
                        ToolTip = 'Skip lines that do not have a Vendor No.';
                    }
                    field(RequireCustomer; RequireCustomer)
                    {
                        ApplicationArea = All;
                        Caption = 'Require Sell-to Customer No.';
                        ToolTip = 'Skip lines that do not have a Sell-to Customer No.';
                    }
                    field(UseDueDateAsExpectedReceipt; UseDueDateAsExpectedReceipt)
                    {
                        ApplicationArea = All;
                        Caption = 'Set Expected Receipt Date from Due Date';
                        ToolTip = 'If enabled, PO line Expected Receipt Date = requisition line Due Date.';
                    }
                    field(GroupAlsoByLocation; GroupAlsoByLocation)
                    {
                        ApplicationArea = All;
                        Caption = 'Group also by Location';
                        ToolTip = 'Creates separate POs per (Vendor, Customer, Location).';
                    }
                }
            }
        }
        actions { }
    }

    trigger OnInitReport()
    begin
        // Default options before the request page opens
        OnlyTypeItem := true;
        OnlyPositiveQty := true;
        RequireVendor := true;
        RequireCustomer := true;
        UseDueDateAsExpectedReceipt := true;
        GroupAlsoByLocation := false;
    end;

    trigger OnPreReport()
    begin
        // Reset counters & map
        POsCreated := 0;
        LinesCreated := 0;
        SkippedLines := 0;
        CreatedOrderNos := '';
        Clear(KeyToPO);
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

        // Options
        DryRun: Boolean;
        OnlyTypeItem: Boolean;
        OnlyPositiveQty: Boolean;
        RequireVendor: Boolean;
        RequireCustomer: Boolean;
        UseDueDateAsExpectedReceipt: Boolean;
        GroupAlsoByLocation: Boolean;

        // Working records
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        Vendor: Record Vendor;

        // Map (VendorNo|CustNo[|LocCode]) -> PO No.
        KeyToPO: Dictionary of [Text, Text];

        // Single-literal label (no '+')
        SummaryLbl: Label 'Create PO From Req Wks by Cust finished.\nPOs created: %1\nLines created: %2\nLines skipped: %3\nOrder Nos: %4',
            Comment = 'Summary of created POs/lines for Vendor+Customer grouped creation.';

    local procedure ProcessReqLine(var RL: Record "Requisition Line")
    var
        GroupKey: Text;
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

        if RequireCustomer and (RL."Sell-to Customer No." = '') then begin
            SkippedLines += 1;
            exit;
        end;

        // Build grouping key: Vendor|Customer[|Location]
        GroupKey := BuildGroupingKey(RL);

        // Get or create PO for this key
        PONo := GetOrCreatePOForKey(GroupKey, RL);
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

        // Type & Item No.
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

        // Insert line (true to run triggers)
        PurchLine.Insert(true);
        LinesCreated += 1;
    end;

    local procedure BuildGroupingKey(var RL: Record "Requisition Line") GroupKey: Text
    begin
        if GroupAlsoByLocation then
            exit(StrSubstNo('%1|%2|%3', RL."Vendor No.", RL."Sell-to Customer No.", RL."Location Code"))
        else
            exit(StrSubstNo('%1|%2', RL."Vendor No.", RL."Sell-to Customer No."));
    end;

    local procedure GetOrCreatePOForKey(GroupKey: Text; var RL: Record "Requisition Line") PONo: Text
    var
        ExistingNo: Text;
    begin
        // Return existing PO if already created for this key
        if KeyToPO.Get(GroupKey, ExistingNo) then
            exit(ExistingNo);

        if DryRun then begin
            // Mint a fake No. and track it
            ExistingNo := StrSubstNo('DRY-%1', CopyStr(GroupKey, 1, 12));
            if not KeyToPO.ContainsKey(GroupKey) then begin
                KeyToPO.Add(GroupKey, ExistingNo);
                POsCreated += 1;
                AppendOrderNoToSummary(ExistingNo);
            end;
            exit(ExistingNo);
        end;

        // Create the Purchase Header (Order)
        if not Vendor.Get(RL."Vendor No.") then
            exit(''); // missing vendor

        Clear(PurchHeader);
        PurchHeader.Init();
        PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Order);
        PurchHeader.Validate("Buy-from Vendor No.", Vendor."No.");
        PurchHeader.Validate("Document Date", WorkDate());
        PurchHeader.Validate("Posting Date", WorkDate());

        // Tag the PO with the customer number for clarity
        if RL."Sell-to Customer No." <> '' then
            PurchHeader.Validate("Your Reference", RL."Sell-to Customer No.");

        // Optionally separate by location at header level too
        if GroupAlsoByLocation and (RL."Location Code" <> '') then
            PurchHeader.Validate("Location Code", RL."Location Code");

        PurchHeader.Insert(true); // assigns "No."
        ExistingNo := PurchHeader."No.";

        // Track in the map
        if not KeyToPO.ContainsKey(GroupKey) then begin
            KeyToPO.Add(GroupKey, ExistingNo);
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