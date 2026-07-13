codeunit 50218 "IRS1099 Remit Create Forms"

{

    procedure RunCreateFormsByRemitTo()

    var

        CreateRemitForms: Report "IRS 1099 Create Remit Forms";

    begin

        CreateRemitForms.RunModal();

    end;



    procedure CreateRemitForms(

        PeriodNo: Code[20];

        VendorNo: Code[20];

        FormNo: Code[20];

        Replace: Boolean)

    var

        RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        CreatedCount: Integer;

    begin

        BuildRemitBuffer(

            RemitBuffer,

            PeriodNo,

            VendorNo,

            FormNo);



        CreatedCount := CreateDocumentsFromBuffer(

            RemitBuffer,

            Replace);



        Message(

            '%1 IRS 1099 Remit-to form document(s) were created.',

            CreatedCount);

    end;



    local procedure BuildRemitBuffer(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        PeriodNo: Code[20];

        VendorNo: Code[20];

        FormNo: Code[20])

    var

        IRSFormsSetup: Record "IRS Forms Setup";

        IRS1099CalcParameters: Record "IRS 1099 Calc. Params";

        TempVendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer" temporary;

        ParentVendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer" temporary;

        VendorLedgerEntry: Record "Vendor Ledger Entry";

        IRSFormsFacade: Codeunit "IRS Forms Facade";

        EntryNo: Integer;

    begin

        RemitBuffer.Reset();

        RemitBuffer.DeleteAll();



        IRSFormsSetup.Get();



        if not IRSFormsSetup."Collect Details For Line" then
            Error(

                'Collect Details For Line must be enabled in IRS Forms Setup before creating forms by Remit-to Code.');



        IRS1099CalcParameters.Init();

        IRS1099CalcParameters."Period No." := PeriodNo;

        IRS1099CalcParameters."Vendor No." := VendorNo;

        IRS1099CalcParameters."Form No." := FormNo;



        IRSFormsFacade.GetVendorFormBoxAmount(

            TempVendFormBoxBuffer,

            IRS1099CalcParameters);



        TempVendFormBoxBuffer.Reset();

        TempVendFormBoxBuffer.SetRange(

            "Buffer Type",

            TempVendFormBoxBuffer."Buffer Type"::Amount);



        if not TempVendFormBoxBuffer.FindSet() then
            Error(

                'No standard IRS 1099 calculated amounts were found for period %1.',

                PeriodNo);



        repeat

            if ProcessFormByRemitTo(TempVendFormBoxBuffer) then begin

                ParentVendFormBoxBuffer := TempVendFormBoxBuffer;



                TempVendFormBoxBuffer.Reset();

                TempVendFormBoxBuffer.SetRange(

                    "Parent Entry No.",

                    ParentVendFormBoxBuffer."Entry No.");

                TempVendFormBoxBuffer.SetRange(

                    "Buffer Type",

                    TempVendFormBoxBuffer."Buffer Type"::"Ledger Entry");



                if TempVendFormBoxBuffer.FindSet() then
                    repeat

                        if VendorLedgerEntry.Get(

                            TempVendFormBoxBuffer."Vendor Ledger Entry No.")

                        then
                            AddLedgerEntryToRemitBuffer(

                                RemitBuffer,

                                EntryNo,

                                ParentVendFormBoxBuffer,

                                TempVendFormBoxBuffer,

                                VendorLedgerEntry);

                    until TempVendFormBoxBuffer.Next() = 0;



                TempVendFormBoxBuffer.Reset();

                TempVendFormBoxBuffer.SetRange(

                    "Buffer Type",

                    TempVendFormBoxBuffer."Buffer Type"::Amount);



                TempVendFormBoxBuffer.SetPosition(

                    ParentVendFormBoxBuffer.GetPosition());

            end;

        until TempVendFormBoxBuffer.Next() = 0;



        ApplyRemitAdjustments(

            RemitBuffer,

            EntryNo,

            PeriodNo,

            VendorNo,

            FormNo);



        FinalizeRemitBuffer(RemitBuffer);

    end;



    local procedure ProcessFormByRemitTo(

        VendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer"): Boolean

    var

        IRS1099VendorFormBoxSetup: Record "IRS 1099 Vendor Form Box Setup";

    begin

        IRS1099VendorFormBoxSetup.Reset();

        IRS1099VendorFormBoxSetup.SetRange(

            "Period No.",

            VendFormBoxBuffer."Period No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Vendor No.",

            VendFormBoxBuffer."Vendor No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Form No.",

            VendFormBoxBuffer."Form No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Form Box No.",

            VendFormBoxBuffer."Form Box No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Process Form by Remit-to",

            true);



        exit(not IRS1099VendorFormBoxSetup.IsEmpty());

    end;



    local procedure AddLedgerEntryToRemitBuffer(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        var EntryNo: Integer;

        ParentVendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer";

        DetailVendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer";

        VendorLedgerEntry: Record "Vendor Ledger Entry")

    var

        ParentEntryNo: Integer;

        RemitToCode: Code[20];

    begin

        RemitToCode := VendorLedgerEntry."Remit-to Code";



        if RemitToCode = '' then
            exit;



        if not FindRemitBufferGroup(

            RemitBuffer,

            ParentVendFormBoxBuffer."Period No.",

            ParentVendFormBoxBuffer."Vendor No.",

            ParentVendFormBoxBuffer."Form No.",

            ParentVendFormBoxBuffer."Form Box No.",

            RemitToCode)

        then begin

            EntryNo += 1;



            RemitBuffer.Init();

            RemitBuffer."Entry No." := EntryNo;

            RemitBuffer."Detail Line" := false;

            RemitBuffer."Period No." :=

                ParentVendFormBoxBuffer."Period No.";

            RemitBuffer."Vendor No." :=

                ParentVendFormBoxBuffer."Vendor No.";

            RemitBuffer."Form No." :=

                ParentVendFormBoxBuffer."Form No.";

            RemitBuffer."Form Box No." :=

                ParentVendFormBoxBuffer."Form Box No.";

            RemitBuffer."Remit-to Code" := RemitToCode;

            RemitBuffer."Currency Code" :=

                ParentVendFormBoxBuffer."Currency Code";



            ParentVendFormBoxBuffer.CalcFields(

                "Minimum Reportable Amount");



            RemitBuffer."Minimum Reportable Amount" :=

                ParentVendFormBoxBuffer."Minimum Reportable Amount";



            RemitBuffer.Insert();



            ParentEntryNo := RemitBuffer."Entry No.";

        end else
            ParentEntryNo := RemitBuffer."Entry No.";



        RemitBuffer."Calculated Amount" +=

            DetailVendFormBoxBuffer."Calculated Amount";



        RemitBuffer."Reporting Amount" :=

            RemitBuffer."Calculated Amount" +

            RemitBuffer."Adjustment Amount";



        RemitBuffer.Modify();



        InsertRemitBufferDetail(

            RemitBuffer,

            EntryNo,

            ParentEntryNo,

            DetailVendFormBoxBuffer."Vendor Ledger Entry No.",

            DetailVendFormBoxBuffer."Calculated Amount");

    end;



    local procedure FindRemitBufferGroup(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        PeriodNo: Code[20];

        VendorNo: Code[20];

        FormNo: Code[20];

        FormBoxNo: Code[20];

        RemitToCode: Code[20]): Boolean

    begin

        RemitBuffer.Reset();

        RemitBuffer.SetRange("Detail Line", false);

        RemitBuffer.SetRange("Period No.", PeriodNo);

        RemitBuffer.SetRange("Vendor No.", VendorNo);

        RemitBuffer.SetRange("Form No.", FormNo);

        RemitBuffer.SetRange("Form Box No.", FormBoxNo);

        RemitBuffer.SetRange("Remit-to Code", RemitToCode);



        exit(RemitBuffer.FindFirst());

    end;



    local procedure InsertRemitBufferDetail(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        var EntryNo: Integer;

        ParentEntryNo: Integer;

        VendorLedgerEntryNo: Integer;

        CalculatedAmount: Decimal)

    begin

        EntryNo += 1;



        RemitBuffer.Init();

        RemitBuffer."Entry No." := EntryNo;

        RemitBuffer."Parent Entry No." := ParentEntryNo;

        RemitBuffer."Detail Line" := true;

        RemitBuffer."Vendor Ledger Entry No." :=

            VendorLedgerEntryNo;

        RemitBuffer."Calculated Amount" :=

            CalculatedAmount;

        RemitBuffer.Insert();

    end;



    local procedure FinalizeRemitBuffer(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary)

    begin

        RemitBuffer.Reset();

        RemitBuffer.SetRange("Detail Line", false);



        if RemitBuffer.FindSet() then
            repeat

                RemitBuffer."Reporting Amount" :=

                    RemitBuffer."Calculated Amount" +

                    RemitBuffer."Adjustment Amount";



                RemitBuffer."Include In 1099" :=

                    RemitBuffer."Reporting Amount" >=

                    RemitBuffer."Minimum Reportable Amount";



                RemitBuffer.Modify();

            until RemitBuffer.Next() = 0;

    end;



    local procedure CreateDocumentsFromBuffer(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        ReplaceExisting: Boolean): Integer

    var

        CurrentGroup: Record "IRS1099 Remit Buffer" temporary;

        LastPeriodNo: Code[20];

        LastVendorNo: Code[20];

        LastFormNo: Code[20];

        LastRemitToCode: Code[20];

        CreatedCount: Integer;

    begin

        RemitBuffer.Reset();

        RemitBuffer.SetCurrentKey(

            "Period No.",

            "Vendor No.",

            "Form No.",

            "Remit-to Code",

            "Form Box No.",

            "Detail Line");

        RemitBuffer.SetRange("Detail Line", false);



        if not RemitBuffer.FindSet() then
            exit(0);



        repeat

            if

                (RemitBuffer."Period No." <> LastPeriodNo) or

                (RemitBuffer."Vendor No." <> LastVendorNo) or

                (RemitBuffer."Form No." <> LastFormNo) or

                (RemitBuffer."Remit-to Code" <> LastRemitToCode)

            then begin

                CurrentGroup := RemitBuffer;



                if DocumentGroupShouldBeCreated(

                    RemitBuffer,

                    CurrentGroup)

                then
                    if CreateOneRemitDocument(

                        RemitBuffer,

                        CurrentGroup,

                        ReplaceExisting)

                    then
                        CreatedCount += 1;



                LastPeriodNo := CurrentGroup."Period No.";

                LastVendorNo := CurrentGroup."Vendor No.";

                LastFormNo := CurrentGroup."Form No.";

                LastRemitToCode := CurrentGroup."Remit-to Code";



                RemitBuffer.Reset();

                RemitBuffer.SetCurrentKey(

                    "Period No.",

                    "Vendor No.",

                    "Form No.",

                    "Remit-to Code",

                    "Form Box No.",

                    "Detail Line");

                RemitBuffer.SetRange("Detail Line", false);

                RemitBuffer.SetPosition(CurrentGroup.GetPosition());

            end;

        until RemitBuffer.Next() = 0;



        exit(CreatedCount);

    end;



    local procedure DocumentGroupShouldBeCreated(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        CurrentGroup: Record "IRS1099 Remit Buffer" temporary): Boolean

    begin

        RemitBuffer.Reset();

        RemitBuffer.SetRange("Detail Line", false);

        RemitBuffer.SetRange(

            "Period No.",

            CurrentGroup."Period No.");

        RemitBuffer.SetRange(

            "Vendor No.",

            CurrentGroup."Vendor No.");

        RemitBuffer.SetRange(

            "Form No.",

            CurrentGroup."Form No.");

        RemitBuffer.SetRange(

            "Remit-to Code",

            CurrentGroup."Remit-to Code");

        RemitBuffer.SetRange("Include In 1099", true);



        exit(not RemitBuffer.IsEmpty());

    end;



    local procedure CreateOneRemitDocument(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        CurrentGroup: Record "IRS1099 Remit Buffer" temporary;

        ReplaceExisting: Boolean): Boolean

    var

        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header";

        IRS1099FormDocLine: Record "IRS 1099 Form Doc. Line";

        LineNo: Integer;

    begin

        if not PrepareExistingDocument(

            CurrentGroup,

            ReplaceExisting)

        then
            exit(false);



        IRS1099FormDocHeader.Init();

        IRS1099FormDocHeader."Period No." :=

            CurrentGroup."Period No.";

        IRS1099FormDocHeader."Vendor No." :=

            CurrentGroup."Vendor No.";

        IRS1099FormDocHeader."Form No." :=

            CurrentGroup."Form No.";



        IRS1099FormDocHeader.Validate("Vendor No.");

        IRS1099FormDocHeader.Validate(

            "Remit-to Code",

            CurrentGroup."Remit-to Code");



        IRS1099FormDocHeader.Insert(true);



        RemitBuffer.Reset();

        RemitBuffer.SetRange("Detail Line", false);

        RemitBuffer.SetRange(

            "Period No.",

            CurrentGroup."Period No.");

        RemitBuffer.SetRange(

            "Vendor No.",

            CurrentGroup."Vendor No.");

        RemitBuffer.SetRange(

            "Form No.",

            CurrentGroup."Form No.");

        RemitBuffer.SetRange(

            "Remit-to Code",

            CurrentGroup."Remit-to Code");



        if RemitBuffer.FindSet() then
            repeat

                LineNo += 1000;



                IRS1099FormDocLine.Init();

                IRS1099FormDocLine.Validate(

                    "Document ID",

                    IRS1099FormDocHeader.ID);



                IRS1099FormDocLine."Period No." :=

                    IRS1099FormDocHeader."Period No.";

                IRS1099FormDocLine."Vendor No." :=

                    IRS1099FormDocHeader."Vendor No.";

                IRS1099FormDocLine."Form No." :=

                    IRS1099FormDocHeader."Form No.";

                IRS1099FormDocLine."Form Box No." :=

                    RemitBuffer."Form Box No.";

                IRS1099FormDocLine."Line No." :=

                    LineNo;

                IRS1099FormDocLine."Currency Code" :=

                    RemitBuffer."Currency Code";

                IRS1099FormDocLine."Minimum Reportable Amount" :=

                    RemitBuffer."Minimum Reportable Amount";

                IRS1099FormDocLine."Adjustment Amount" :=

                    RemitBuffer."Adjustment Amount";



                IRS1099FormDocLine.Validate(

                    "Calculated Amount",

                    RemitBuffer."Calculated Amount");



                IRS1099FormDocLine.Validate(

                    Amount,

                    RemitBuffer."Reporting Amount");



                IRS1099FormDocLine.Validate(

                    "Include In 1099",

                    RemitBuffer."Include In 1099");



                IRS1099FormDocLine.Insert(true);



                CreateLineDetails(

                    RemitBuffer,

                    IRS1099FormDocHeader.ID,

                    LineNo);

            until RemitBuffer.Next() = 0;



        exit(true);

    end;



    local procedure PrepareExistingDocument(

        CurrentGroup: Record "IRS1099 Remit Buffer" temporary;

        ReplaceExisting: Boolean): Boolean

    var

        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header";

    begin

        IRS1099FormDocHeader.Reset();

        IRS1099FormDocHeader.SetRange(

            "Period No.",

            CurrentGroup."Period No.");

        IRS1099FormDocHeader.SetRange(

            "Vendor No.",

            CurrentGroup."Vendor No.");

        IRS1099FormDocHeader.SetRange(

            "Form No.",

            CurrentGroup."Form No.");

        IRS1099FormDocHeader.SetRange(

            "Remit-to Code",

            CurrentGroup."Remit-to Code");



        if not IRS1099FormDocHeader.FindFirst() then
            exit(true);



        if not ReplaceExisting then
            exit(false);



        if IRS1099FormDocHeader.Status <>

           IRS1099FormDocHeader.Status::Open

        then
            Error(

                'The existing 1099 form for Vendor %1, Form %2, and Remit-to Code %3 cannot be replaced because its status is %4.',

                CurrentGroup."Vendor No.",

                CurrentGroup."Form No.",

                CurrentGroup."Remit-to Code",

                IRS1099FormDocHeader.Status);



        IRS1099FormDocHeader.Delete(true);



        exit(true);

    end;



    local procedure CreateLineDetails(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        DocumentID: Integer;

        LineNo: Integer)

    var

        IRSFormsSetup: Record "IRS Forms Setup";

        IRS1099FormDocLineDetail: Record "IRS 1099 Form Doc. Line Detail";

        ParentEntryNo: Integer;

    begin

        IRSFormsSetup.Get();



        if not IRSFormsSetup."Collect Details For Line" then
            exit;



        ParentEntryNo := RemitBuffer."Entry No.";



        RemitBuffer.Reset();

        RemitBuffer.SetRange(

            "Parent Entry No.",

            ParentEntryNo);

        RemitBuffer.SetRange("Detail Line", true);



        if RemitBuffer.FindSet() then
            repeat

                IRS1099FormDocLineDetail.Init();

                IRS1099FormDocLineDetail.Validate(

                    "Document ID",

                    DocumentID);

                IRS1099FormDocLineDetail.Validate(

                    "Line No.",

                    LineNo);

                IRS1099FormDocLineDetail.Validate(

                    "Vendor Ledger Entry No.",

                    RemitBuffer."Vendor Ledger Entry No.");



                IRS1099FormDocLineDetail."Calculated Amount" :=

                    RemitBuffer."Calculated Amount";



                IRS1099FormDocLineDetail.Insert(true);

            until RemitBuffer.Next() = 0;

    end;



    local procedure ApplyRemitAdjustments(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        var EntryNo: Integer;

        PeriodNo: Code[20];

        VendorNo: Code[20];

        FormNo: Code[20])

    var

        IRS1099Adjustment: Record "IRS 1099 Vendor Form Box Adj.";

    begin

        IRS1099Adjustment.Reset();

        IRS1099Adjustment.SetRange("Period No.", PeriodNo);



        if VendorNo <> '' then
            IRS1099Adjustment.SetRange("Vendor No.", VendorNo);



        if FormNo <> '' then
            IRS1099Adjustment.SetRange("Form No.", FormNo);



        IRS1099Adjustment.SetFilter("Remit-to Code", '<>%1', '');



        if IRS1099Adjustment.FindSet() then
            repeat

                if AdjustmentUsesRemitProcessing(IRS1099Adjustment) then
                    AddAdjustmentToRemitBuffer(

                        RemitBuffer,

                        EntryNo,

                        IRS1099Adjustment);

            until IRS1099Adjustment.Next() = 0;

    end;



    local procedure AdjustmentUsesRemitProcessing(

        IRS1099Adjustment: Record "IRS 1099 Vendor Form Box Adj."): Boolean

    var

        IRS1099VendorFormBoxSetup: Record "IRS 1099 Vendor Form Box Setup";

    begin

        IRS1099VendorFormBoxSetup.Reset();

        IRS1099VendorFormBoxSetup.SetRange(

            "Period No.",

            IRS1099Adjustment."Period No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Vendor No.",

            IRS1099Adjustment."Vendor No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Form No.",

            IRS1099Adjustment."Form No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Form Box No.",

            IRS1099Adjustment."Form Box No.");

        IRS1099VendorFormBoxSetup.SetRange(

            "Process Form by Remit-to",

            true);



        exit(not IRS1099VendorFormBoxSetup.IsEmpty());

    end;



    local procedure AddAdjustmentToRemitBuffer(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary;

        var EntryNo: Integer;

        IRS1099Adjustment: Record "IRS 1099 Vendor Form Box Adj.")

    begin

        if not FindRemitBufferGroup(

            RemitBuffer,

            IRS1099Adjustment."Period No.",

            IRS1099Adjustment."Vendor No.",

            IRS1099Adjustment."Form No.",

            IRS1099Adjustment."Form Box No.",

            IRS1099Adjustment."Remit-to Code")

        then begin

            EntryNo += 1;



            RemitBuffer.Init();

            RemitBuffer."Entry No." := EntryNo;

            RemitBuffer."Detail Line" := false;

            RemitBuffer."Period No." :=

                IRS1099Adjustment."Period No.";

            RemitBuffer."Vendor No." :=

                IRS1099Adjustment."Vendor No.";

            RemitBuffer."Form No." :=

                IRS1099Adjustment."Form No.";

            RemitBuffer."Form Box No." :=

                IRS1099Adjustment."Form Box No.";

            RemitBuffer."Remit-to Code" :=

                IRS1099Adjustment."Remit-to Code";



            SetMinimumReportableAmount(RemitBuffer);



            RemitBuffer.Insert();

        end;



        RemitBuffer."Adjustment Amount" += IRS1099Adjustment.Amount;

        RemitBuffer.Modify();

    end;



    local procedure SetMinimumReportableAmount(

        var RemitBuffer: Record "IRS1099 Remit Buffer" temporary)

    var

        TempVendFormBoxBuffer: Record "IRS 1099 Vend. Form Box Buffer" temporary;

    begin

        TempVendFormBoxBuffer.Init();

        TempVendFormBoxBuffer."Period No." :=

            RemitBuffer."Period No.";

        TempVendFormBoxBuffer."Vendor No." :=

            RemitBuffer."Vendor No.";

        TempVendFormBoxBuffer."Form No." :=

            RemitBuffer."Form No.";

        TempVendFormBoxBuffer."Form Box No." :=

            RemitBuffer."Form Box No.";



        TempVendFormBoxBuffer.CalcFields(

            "Minimum Reportable Amount");



        RemitBuffer."Minimum Reportable Amount" :=

            TempVendFormBoxBuffer."Minimum Reportable Amount";

    end;

}