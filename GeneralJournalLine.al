codeunit 50060 "Vendor GJ Line Creator"
{
    // Creates a Gen. Journal Line in the company specified on Purchases & Payables Setup
    // ("POBO Corporate Company Name") of the CURRENT company.
    procedure CreateVendorGJLine(
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        VendorNo: Code[20];
        PostingDate: Date;
        DocumentNo: Code[20];
        ExternalDocumentNo: Code[35];
        Amount: Decimal;
        BalAccountNo: Code[20];
        DimPairs: Dictionary of [Text, Text] // Dimension Code -> Dimension Value Code
    )
    var
        // Read setup in current company
        PurchSetup: Record "Purchases & Payables Setup";
        TargetCompany: Text[100];

        // Target-company records
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        Vendor: Record Vendor;
        DimSetEntry: Record "Dimension Set Entry" temporary;

        // Helpers
        DimMgt: Codeunit DimensionManagement;
        Keys: List of [Text];
        i: Integer;
        DimCodeTxt: Text;
        DimValTxt: Text;
        NextLineNo: Integer;
    begin
        // 1) Determine target company from Purchases & Payables Setup (current company)
        if not PurchSetup.Get() then
            Error('Purchases & Payables Setup is missing in the current company.');
        TargetCompany := PurchSetup."POBO Corporate Company Name";
        if TargetCompany = '' then
            Error('Pay on Behalf Of Corporate Company Name is not set in Purchases & Payables Setup.');

        // 2) Switch relevant records to the target company
        GenJnlLine.ChangeCompany(TargetCompany);
        GenJnlBatch.ChangeCompany(TargetCompany);
        Vendor.ChangeCompany(TargetCompany);
        DimSetEntry.ChangeCompany(TargetCompany);

        // 3) Validate batch & vendor exist in the TARGET company
        if not GenJnlBatch.Get(PurchSetup."POBO Purchase Journal Template", PurchSetup."POBO Purchase Journal Batch") then
            Error('Journal batch %1 / %2 was not found in company %3.', JournalTemplateName, JournalBatchName, TargetCompany);
        if not Vendor.Get(VendorNo) then
            Error('Vendor %1 was not found in company %2.', VendorNo, TargetCompany);

        // 4) Next Line No. in TARGET company
        NextLineNo := GetNextLineNoTarget(JournalTemplateName, JournalBatchName, TargetCompany);

        // 5) Build the line (in TARGET company)
        GenJnlLine.Init();
        GenJnlLine.Validate("Journal Template Name", PurchSetup."POBO Purchase Journal Template");
        GenJnlLine.Validate("Journal Batch Name", PurchSetup."POBO Purchase Journal Batch");
        GenJnlLine."Line No." := NextLineNo;

        GenJnlLine.Validate("Posting Date", PostingDate);
        if DocumentNo <> '' then
            GenJnlLine.Validate("Document No.", DocumentNo);
        if ExternalDocumentNo <> '' then
            GenJnlLine.Validate("External Document No.", ExternalDocumentNo);

        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Vendor);
        GenJnlLine.Validate("Account No.", Vendor."No.");

        // Amount sign depends on your scenario (invoice/payment). Adjust at the caller if needed.
        GenJnlLine.Validate(Amount, Amount);

        if BalAccountNo <> '' then begin
            GenJnlLine.Validate("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account"); // change if you need Bank/Vendor/etc.
            GenJnlLine.Validate("Bal. Account No.", BalAccountNo);
        end;

        // 6) Dimensions → build Dimension Set ID in TARGET company
        if DimPairs.Count() > 0 then begin
            Keys := DimPairs.Keys();
            for i := 1 to Keys.Count() do begin
                if DimPairs.Get(Keys.Get(i), DimValTxt) then begin
                    DimCodeTxt := CopyStr(UpperCase(Keys.Get(i)), 1, 20);
                    DimValTxt := CopyStr(DimValTxt, 1, 20);

                    DimSetEntry.Init();
                    DimSetEntry."Dimension Code" := DimCodeTxt;
                    DimSetEntry."Dimension Value Code" := DimValTxt;
                    DimSetEntry.Insert();
                end;
            end;
            GenJnlLine."Dimension Set ID" := DimMgt.GetDimensionSetID(DimSetEntry);
        end;

        // 7) Insert in TARGET company
        GenJnlLine.Insert(true);
    end;

    local procedure GetNextLineNoTarget(JTemplate: Code[10]; JBatch: Code[10]; CompanyName: Text) NextNo: Integer
    var
        GJL: Record "Gen. Journal Line";
    begin
        GJL.ChangeCompany(CompanyName);
        GJL.SetRange("Journal Template Name", JTemplate);
        GJL.SetRange("Journal Batch Name", JBatch);
        if GJL.FindLast() then
            exit(GJL."Line No." + 10000)
        else
            exit(10000);
    end;
}