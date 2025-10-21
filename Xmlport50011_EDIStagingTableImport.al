xmlport 50011 "EDI Staging Table Import"
{
    Caption = 'EDI Staging Table Import';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // Root: <Root>
        textelement(Root)
        {
            // Table node: <EDIStaging> bound to Country Registration Detail
            tableelement(EDIStaging; "Country Registration Detail")
            {
                // Staging/import logic is custom; we won't auto-insert rows by default.
                // Flip to true if you decide to insert directly.
                AutoSave = false;

                // Child text value: <txtValue>
                textelement(txtValue) { }

                trigger OnAfterGetRecord()
                var
                    CRD: Record "Country Registration Detail";
                begin
                    // TODO: Use txtValue to update/insert into "Country Registration Detail".
                    // Example skeleton (adjust to your real parsing/fields):

                    // if txtValue <> '' then begin
                    //     // Parse txtValue into fields you care about
                    //     // e.g., Country Code|Registration No.|Type|No.|...
                    //     // ParseAndUpsertCRD(txtValue);
                    // end;
                end;
            }
        }
    }

    requestpage { }

    // === Helpers (optional) ===
    // Example parser stub if txtValue is a pipe-delimited payload.
    local procedure ParseAndUpsertCRD(Payload: Text)
    var
        Parts: List of [Text];
        CRD: Record "Country Registration Detail";
        CountryCode: Code[10];
        RegistrationNo: Text[50];
        TypeOpt: Option " ",Item,Customer; // adjust to your actual option members
        NoCode: Code[20];
    begin
        // Split payload (adjust delimiter as needed)
        Parts := SplitText(Payload, '|');

        // Guard: need at least 4 parts for this example
        if Parts.Count < 4 then
            Error('Invalid payload for Country Registration Detail. Got: %1', Payload);

        CountryCode := CopyStr(Parts.Get(1), 1, MaxStrLen(CountryCode));
        RegistrationNo := CopyStr(Parts.Get(2), 1, MaxStrLen(RegistrationNo));
        NoCode := CopyStr(Parts.Get(4), 1, MaxStrLen(NoCode));

        // Convert type text to option (example)
        case UpperCase(Parts.Get(3)) of
            'ITEM':
                TypeOpt := TypeOpt::Item;
            'CUSTOMER':
                TypeOpt := TypeOpt::Customer;
            else
                TypeOpt := TypeOpt::" ";
        end;

        // Upsert example (adjust key structure to your table’s primary key)
        CRD.Reset();
        CRD.SetRange("Country Code", CountryCode);
        CRD.SetRange("Registration No.", RegistrationNo);
        CRD.SetRange(Type, TypeOpt);
        CRD.SetRange("No.", NoCode);

        if not CRD.FindFirst() then begin
            CRD.Init();
            CRD.Validate("Country Code", CountryCode);
            CRD.Validate("Registration No.", RegistrationNo);
            CRD.Validate(Type, TypeOpt);
            CRD.Validate("No.", NoCode);
            CRD.Insert(true);
        end else begin
            // CRD.Modify(true); // set more fields before modifying
        end;
    end;

    local procedure SplitText(Value: Text; Delim: Text): List of [Text]
    var
        L: List of [Text];
        StartPos: Integer;
        DelimPos: Integer;
        Piece: Text;
    begin
        StartPos := 1;
        repeat
            DelimPos := StrPos(CopyStr(Value, StartPos), Delim);
            if DelimPos = 0 then begin
                Piece := CopyStr(Value, StartPos, MaxStrLen(Value));
                if Piece <> '' then
                    L.Add(Piece);
                exit(L);
            end else begin
                Piece := CopyStr(Value, StartPos, DelimPos - 1);
                L.Add(Piece);
                StartPos := StartPos + DelimPos + StrLen(Delim) - 1;
            end;
        until false;
    end;
}