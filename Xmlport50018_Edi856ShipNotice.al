xmlport 50018 "EDI 856 Ship Notice" //50014
{
    Caption = 'EDI 856 Ship Notice';
    Direction = Import;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Root
        textelement(ShipNotice)
        {
            // Header
            textelement(PONumber) { }

            // Container
            textelement(Details)
            {
                // Repeating detail block
                textelement(Detail)
                {
                    MinOccurs = Zero;
                    MaxOccurs = Unbounded;

                    textelement(LineNo) { MinOccurs = Zero; }
                    textelement(ItemNo) { MinOccurs = Zero; }
                    textelement(Qty) { MinOccurs = Zero; }
                    textelement(LotNo) { MinOccurs = Zero; }
                    textelement(LineWeight) { MinOccurs = Zero; }

                    // Last field in the block – use it to trigger line processing
                    textelement(ExpirationDate)
                    {
                        MinOccurs = Zero;
                        trigger OnAfterAssignVariable()
                        begin
                            ProcessDetail();
                        end;
                    }
                }
            }
        }
    }

    requestpage { layout { } }

    var
        ExpectedPONo: Code[20];
        PurchLine: Record "Purchase Line";

    procedure SetExpectedPONo(PONo: Code[20])
    begin
        ExpectedPONo := PONo;
    end;

    local procedure ProcessDetail()
    var
        LineNoInt: Integer;
        QtyDec: Decimal;
        WtDec: Decimal;
    begin
        // Validate PO number (optional, mirrors your NAV check)
        if (ExpectedPONo <> '') and (PONumber <> ExpectedPONo) then
            Error('PO in file (%1) differs from selected PO (%2).', PONumber, ExpectedPONo);

        // Parse line no
        if (LineNo <> '') and not Evaluate(LineNoInt, LineNo) then
            Error('Invalid LineNo: %1', LineNo);

        // Find the purchase line
        if not PurchLine.Get(PurchLine."Document Type"::Order, PONumber, LineNoInt) then
            Error('Purchase Line not found for PO %1 / Line %2.', PONumber, LineNo);

        // Optional qty parsing (kept for future use)
        if Qty <> '' then
            Evaluate(QtyDec, Qty);

        // If your DB has "Actual Weight LB", add to it
        if LineWeight <> '' then
            if Evaluate(WtDec, LineWeight) then
                UpdateDecimalFieldIfExists(PurchLine, 'Actual Weight LB', WtDec, true);

        // TODO: Lot/Expiration reservation logic when ready
        // LotNo, ExpirationDate are available here if you want to create item tracking.
    end;

    local procedure UpdateDecimalFieldIfExists(var PL: Record "Purchase Line"; FieldName: Text; NewValue: Decimal; AddToExisting: Boolean)
    var
        RRef: RecordRef;
        FMeta: Record Field;
        FRef: FieldRef;
        ExistingDec: Decimal;
    begin
        RRef.GetTable(PL);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            if AddToExisting then begin
                Evaluate(ExistingDec, Format(FRef.Value));
                FRef.Value := ExistingDec + NewValue;
            end else
                FRef.Value := NewValue;
            RRef.Modify();
        end;
    end;
}