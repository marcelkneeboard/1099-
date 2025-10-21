page 50124 "Sales Shipment Totals / Month" //50124
{
    PageType = ListPart;
    SourceTable = Integer;
    SourceTableTemporary = true;
    Caption = 'Sales Shipment Totals / Month';
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(TotalsLbl; TotalsLbl)
                {
                    ApplicationArea = All;
                    Caption = 'Totals';
                    ToolTip = 'Label for the totals row.';
                }
                field(CurrentMonth; CurrentMonth)
                {
                    ApplicationArea = All;
                    Caption = 'Month''s Subtotal';
                    ToolTip = 'Total quantity shipped in the current month.';
                }
                field(CurrentWeek; CurrentWeek)
                {
                    ApplicationArea = All;
                    Caption = 'Current Week';
                    ToolTip = 'Total quantity shipped in the next 7 days starting today.';
                }
                field(NextWeek; NextWeek)
                {
                    ApplicationArea = All;
                    Caption = 'Week 2';
                    ToolTip = 'Total quantity shipped in days 8–14 from today.';
                }
                field(TwoWeeks; TwoWeeks)
                {
                    ApplicationArea = All;
                    Caption = 'Week 3';
                    ToolTip = 'Total quantity shipped in days 15–21 from today.';
                }
                field(ThreeWeeks; ThreeWeeks)
                {
                    ApplicationArea = All;
                    Caption = 'Week 4';
                    ToolTip = 'Total quantity shipped in days 22–28 from today.';
                }
                field(FourPlusWeeks; FourPlusWeeks)
                {
                    ApplicationArea = All;
                    Caption = 'Week 5+';
                    ToolTip = 'Total quantity shipped 29+ days from today.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Ensure our single display row exists
        if not Rec.FindFirst() then begin
            Rec.Number := 1;
            Rec.Insert();
        end;

        TotalsLbl := 'Totals';
        CalcTotals();
    end;

    trigger OnAfterGetRecord()
    begin
        // Keep values up-to-date (single row)
        CalcTotals();
    end;

    local procedure CalcTotals()
    var
        todayD: Date;
        // Month boundaries
        firstOfMonth: Date;
        firstOfNextMonth: Date;
        lastOfMonth: Date;
        // Week windows (simple 7-day buckets from today)
        w1Start: Date;
        w1End: Date;
        w2Start: Date;
        w2End: Date;
        w3Start: Date;
        w3End: Date;
        w4Start: Date; // 4+ starts here
    begin
        Clear(CurrentMonth);
        Clear(CurrentWeek);
        Clear(NextWeek);
        Clear(TwoWeeks);
        Clear(ThreeWeeks);
        Clear(FourPlusWeeks);

        todayD := Today;

        // Month math
        firstOfMonth := DMY2Date(1, Date2DMY(todayD, 2), Date2DMY(todayD, 3));
        if Date2DMY(todayD, 2) = 12 then
            firstOfNextMonth := DMY2Date(1, 1, Date2DMY(todayD, 3) + 1)
        else
            firstOfNextMonth := DMY2Date(1, Date2DMY(todayD, 2) + 1, Date2DMY(todayD, 3));
        lastOfMonth := firstOfNextMonth - 1;

        // Simple “weeks” as 7-day buckets forward from today
        w1Start := todayD;
        w1End := todayD + 6;
        w2Start := todayD + 7;
        w2End := todayD + 13;
        w3Start := todayD + 14;
        w3End := todayD + 20;
        w4Start := todayD + 21;      // 21+ to 27 is “Week 4”; 28+ is “Week 5+”

        // Fill values (change Sum* calls to sum Amount instead of Quantity if desired)
        CurrentMonth := SumShippedQtyBetween(firstOfMonth, lastOfMonth);
        CurrentWeek := SumShippedQtyBetween(w1Start, w1End);
        NextWeek := SumShippedQtyBetween(w2Start, w2End);
        TwoWeeks := SumShippedQtyBetween(w3Start, w3End);
        ThreeWeeks := SumShippedQtyBetween(w4Start, w4Start + 6);
        FourPlusWeeks := SumShippedQtyFrom(w4Start + 7);
    end;

    local procedure SumShippedQtyBetween(FromDate: Date; ToDate: Date): Decimal
    var
        ShipHdr: Record "Sales Shipment Header";
        ShipLine: Record "Sales Shipment Line";
        totalQty: Decimal;
    begin
        if (FromDate = 0D) or (ToDate = 0D) then
            exit(0);

        ShipHdr.Reset();
        ShipHdr.SetRange("Posting Date", FromDate, ToDate);
        if ShipHdr.FindSet() then
            repeat
                ShipLine.Reset();
                ShipLine.SetRange("Document No.", ShipHdr."No.");
                ShipLine.SetRange(Type, ShipLine.Type::Item); // count only item lines
                if ShipLine.FindSet() then
                    repeat
                        totalQty += ShipLine.Quantity; // swap to "Quantity (Base)" if you prefer
                    until ShipLine.Next() = 0;
            until ShipHdr.Next() = 0;

        exit(totalQty);
    end;

    local procedure SumShippedQtyFrom(FromDate: Date): Decimal
    var
        ShipHdr: Record "Sales Shipment Header";
        ShipLine: Record "Sales Shipment Line";
        totalQty: Decimal;
    begin
        if FromDate = 0D then
            exit(0);

        ShipHdr.Reset();
        ShipHdr.SetFilter("Posting Date", '>=%1', FromDate);
        if ShipHdr.FindSet() then
            repeat
                ShipLine.Reset();
                ShipLine.SetRange("Document No.", ShipHdr."No.");
                ShipLine.SetRange(Type, ShipLine.Type::Item);
                if ShipLine.FindSet() then
                    repeat
                        totalQty += ShipLine.Quantity;
                    until ShipLine.Next() = 0;
            until ShipHdr.Next() = 0;

        exit(totalQty);
    end;

    var
        TotalsLbl: Text[30];

        CurrentMonth: Decimal;
        CurrentWeek: Decimal;
        NextWeek: Decimal;
        TwoWeeks: Decimal;
        ThreeWeeks: Decimal;
        FourPlusWeeks: Decimal;
}