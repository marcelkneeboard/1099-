xmlport 50117 "EDI 855 Ack. v 1.01Y" //50017
{
    Caption = 'EDI 855 Ack. v 1.01Y';
    Direction = Export;
    Format = Xml;
    UseDefaultNamespace = true;

    schema
    {
        // Root node exactly as requested
        textelement(POConfirmation)
        {
            // Optional detail tag (partner sometimes requires a stub)
            textelement(Detail) { }

            // Purchase Orders
            tableelement(PurchHdr; "Purchase Header")
            {
                SourceTableView = where("Document Type" = const(Order));

                // PONumber as text node (we output our PO No.; switch to External Document No. if needed)
                textelement(PONumber)
                {
                    trigger OnBeforePassVariable()
                    begin
                        PONumber := PurchHdr."No.";
                    end;
                }

                // Lines acknowledged
                tableelement(PurchLine; "Purchase Line")
                {
                    LinkTable = PurchHdr;
                    LinkFields = "Document Type" = FIELD("Document Type"),
                                 "Document No." = FIELD("No.");
                    SourceTableView = where(Type = const(Item));

                    // Your nodes (all text)
                    textelement(LineNo)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            LineNo := Format(PurchLine."Line No.");
                        end;
                    }

                    textelement(Qty)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            Qty := Format(PurchLine.Quantity);
                        end;
                    }

                    textelement(UOM)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if PurchLine."Unit of Measure Code" <> '' then
                                UOM := PurchLine."Unit of Measure Code"
                            else
                                UOM := GetLineFieldText(PurchLine, 'Unit of Measure');
                        end;
                    }

                    // InternalItem = our item no.
                    textelement(InternalItem)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            InternalItem := PurchLine."No.";
                        end;
                    }

                    // ItemNo = vendor item no. (fallback to our item)
                    textelement(ItemNo)
                    {
                        trigger OnBeforePassVariable()
                        var
                            v: Code[20];
                        begin
                            v := PurchLine."Vendor Item No.";
                            if v <> '' then
                                ItemNo := v
                            else
                                ItemNo := PurchLine."No.";
                        end;
                    }

                    // Ack code based on accepted qty vs ordered qty
                    textelement(Ack)
                    {
                        trigger OnBeforePassVariable()
                        var
                            QtyAcceptedDec: Decimal;
                        begin
                            QtyAcceptedDec := GetQtyAccepted(PurchLine);
                            if QtyAcceptedDec = 0 then
                                Ack := 'RJ' // Rejected
                            else if QtyAcceptedDec < PurchLine.Quantity then
                                Ack := 'PR' // Partial
                            else
                                Ack := 'AC'; // Accepted
                        end;
                    }

                    textelement(ItemAccepted)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ItemAccepted := IIFText(GetQtyAccepted(PurchLine) > 0, 'Yes', 'No');
                        end;
                    }

                    textelement(QtyAccepted)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            QtyAccepted := Format(GetQtyAccepted(PurchLine));
                        end;
                    }

                    textelement(UOMAccepted)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            if PurchLine."Unit of Measure Code" <> '' then
                                UOMAccepted := PurchLine."Unit of Measure Code"
                            else
                                UOMAccepted := GetLineFieldText(PurchLine, 'Unit of Measure');
                        end;
                    }

                    // ETA / EstimatedDeliverDate → Expected Receipt Date
                    textelement(ETA)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            ETA := Format(PurchLine."Expected Receipt Date");
                        end;
                    }

                    textelement(EstimatedDeliverDate)
                    {
                        trigger OnBeforePassVariable()
                        begin
                            EstimatedDeliverDate := Format(PurchLine."Expected Receipt Date");
                        end;
                    }
                }
            }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Filters)
                {
                    field(VendorFilter; VendorFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Buy-from Vendor No. filter';
                    }
                    field(POFilter; POFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'PO No. filter';
                    }
                    field(DateFrom; DateFrom)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Date from';
                    }
                    field(DateTo; DateTo)
                    {
                        ApplicationArea = All;
                        Caption = 'Order Date to';
                    }
                }
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        if VendorFilter <> '' then
            PurchHdr.SetFilter("Buy-from Vendor No.", VendorFilter);
        if POFilter <> '' then
            PurchHdr.SetFilter("No.", POFilter);
        if DateFrom <> 0D then
            PurchHdr.SetRange("Order Date", DateFrom, SelectMaxDate(DateTo));
    end;

    var
        VendorFilter: Code[20];
        POFilter: Code[20];
        DateFrom: Date;
        DateTo: Date;

    // ===== Helpers =====
    local procedure GetQtyAccepted(var L: Record "Purchase Line"): Decimal
    begin
        // Using Outstanding Quantity as the "accepted" qty proxy.
        // If you store confirmed qty elsewhere, point me to that field and I’ll switch it.
        exit(L."Outstanding Quantity");
    end;

    local procedure IIFText(Cond: Boolean; TrueTxt: Text; FalseTxt: Text): Text
    begin
        if Cond then
            exit(TrueTxt);
        exit(FalseTxt);
    end;

    local procedure GetLineFieldText(var L: Record "Purchase Line"; FieldName: Text): Text
    var
        RRef: RecordRef;
        FRef: FieldRef;
        FMeta: Record Field;
    begin
        RRef.GetTable(L);
        FMeta.Reset();
        FMeta.SetRange(TableNo, Database::"Purchase Line");
        FMeta.SetRange(FieldName, FieldName);
        if FMeta.FindFirst() then begin
            FRef := RRef.Field(FMeta."No.");
            exit(Format(FRef.Value));
        end;
        exit('');
    end;

    local procedure SelectMaxDate(Input: Date): Date
    begin
        if Input = 0D then
            exit(DMY2Date(31, 12, 9999));
        exit(Input);
    end;
}