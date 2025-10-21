xmlport 50015 "EDI 855 Acknowledgement" //50015
{
    Caption = 'EDI 855 Acknowledgement';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(POConfirmation)
        {
            textelement(PONumber) { }

            textelement(Detail)
            {
                MinOccurs = Zero;
                MaxOccurs = Unbounded;

                textelement(LineNo) { }
                textelement(QtyAccepted) { }
                textelement(UOMAccepted) { }
                textelement(ETA) { }
                textelement(EstimatedDeliverDate)
                {
                    trigger OnAfterAssignVariable()
                    begin
                        ProcessLine();
                    end;
                }
            }
        }
    }

    requestpage { layout { } }

    var
        PurchHeaderCtx: Record "Purchase Header";
        PurchLine: Record "Purchase Line";

    procedure SetPurchaseHeader(var PurchHeader: Record "Purchase Header")
    begin
        PurchHeaderCtx := PurchHeader;
    end;

    local procedure ProcessLine()
    var
        LineNoInt: Integer;
        QtyAcc: Decimal;
        ExpectedDate: Date;
    begin
        if PurchHeaderCtx."No." <> '' then
            if PONumber <> PurchHeaderCtx."No." then
                Error(
                  'Purchase Order No. %1 in the file is different than current Purchase Order No. %2.',
                  PONumber, PurchHeaderCtx."No.");

        Evaluate(LineNoInt, LineNo);
        Evaluate(QtyAcc, QtyAccepted);
        ExpectedDate := ParseDate(EstimatedDeliverDate);

        if PurchLine.Get(PurchLine."Document Type"::Order, PONumber, LineNoInt) then begin
            // If you DON'T have this custom field on Purchase Line, comment the next line out.
            if QtyAcc <> 0 then
                PurchLine.Validate("EDI Qty Accepted", QtyAcc);

            if ExpectedDate <> 0D then
                PurchLine.Validate("Expected Receipt Date", ExpectedDate);
            PurchLine.Modify(true);

            if PurchHeaderCtx.Get(PurchLine."Document Type", PONumber) then begin
                if ExpectedDate <> 0D then
                    PurchHeaderCtx.Validate("Expected Receipt Date", ExpectedDate);

                // If you added this field via tableextension, keep it; otherwise remove it.
                if PurchLine.Quantity <> QtyAcc then
                    PurchHeaderCtx."EDI Qty Change" := true;

                PurchHeaderCtx."EDI Acknowledgement Date" := Today();
                PurchHeaderCtx.Modify(true);
            end;
        end;

        Clear(LineNo);
        Clear(QtyAccepted);
        Clear(UOMAccepted);
        Clear(ETA);
        Clear(EstimatedDeliverDate);
    end;

    local procedure ParseDate(DateTxt: Text): Date
    var
        ParsedDate: Date;
        YearInt: Integer;
        MonthInt: Integer;
        DayInt: Integer;
        YearTxt: Text[4];
        MonthTxt: Text[2];
        DayTxt: Text[2];
    begin
        // Try native evaluation first (handles 2025-10-07 etc.)
        if Evaluate(ParsedDate, DateTxt) then
            exit(ParsedDate);

        // Try YYYYMMDD
        if StrLen(DateTxt) >= 8 then begin
            YearTxt := CopyStr(DateTxt, 1, 4);
            MonthTxt := CopyStr(DateTxt, 5, 2);
            DayTxt := CopyStr(DateTxt, 7, 2);
            if Evaluate(YearInt, YearTxt) and Evaluate(MonthInt, MonthTxt) and Evaluate(DayInt, DayTxt) then
                exit(DMY2Date(DayInt, MonthInt, YearInt));
        end;

        exit(0D);
    end;
}