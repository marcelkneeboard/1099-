xmlport 50013 "EDI Staging Table Import-New"
{
    Caption = 'EDI Staging Table Import-New';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // <Root>
        textelement(Root)
        {
            // <EDIStaging> bound to Country Registration Detail
            tableelement(EDIStaging; "Country Registration Detail")
            {
                // We’ll control inserts/updates manually
                AutoSave = false;

                // <txtValue>
                textelement(txtValue) { }

                trigger OnAfterGetRecord()
                begin
                    // TODO: parse txtValue and insert/update into Country Registration Detail
                    // Example (uncomment and tailor when you know the payload format):
                    // ParseAndUpsertCRD(txtValue);
                end;
            }
        }
    }

    requestpage { }

    // ===== Helpers (optional) =====
    // Example upsert parser assuming pipe-delimited text in txtValue:
    // CountryCode|RegistrationNo|Type|No
    // e.g.: US|REG-123|ITEM|1000
    local procedure ParseAndUpsertCRD(Payload: Text)
    var
        Parts: List of [Text];
        CRD: Record "Country Registration Detail";
        CountryCode: Code[10];
        RegistrationNo: Text[50];
        NoCode: Code[20];
        TypeOpt: Option " ",Item,Customer; // adjust to actual option members in your table
    begin
        Parts := SplitText(Payload, '|');
        if Parts.Count < 4 then
            Error('Invalid payload for Country Registration Detail. Got: %1', Payload);

        CountryCode := CopyStr(Parts.Get(1), 1, MaxStrLen(CountryCode));
        RegistrationNo := CopyStr(Parts.Get(2), 1, MaxStrLen(RegistrationNo));
        NoCode := CopyStr(Parts.Get(4), 1, MaxStrLen(NoCode));

        case UpperCase(Parts.Get(3)) of
            'ITEM':
                TypeOpt := TypeOpt::Item;
            'CUSTOMER':
                TypeOpt := TypeOpt::Customer;
            else
                TypeOpt := TypeOpt::" ";
        end;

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
            // Set additional fields as needed before modify
            // CRD.Validate("HTS Code", ...);
            // CRD.Validate("Registration Expiration", ...);
            CRD.Modify(true);
        end;
    end;

    local procedure SplitText(Value: Text; Delim: Text): List of [Text]
    var
        L: List of [Text];
        StartPos: Integer;
        DelimPos: Integer;
        Piece: Text;
        Remainder: Text;
    begin
        StartPos := 1;
        Remainder := Value;
        repeat
            DelimPos := StrPos(Remainder, Delim);
            if DelimPos = 0 then begin
                Piece := Remainder;
                if Piece <> '' then
                    L.Add(Piece);
                exit(L);
            end else begin
                Piece := CopyStr(Remainder, 1, DelimPos - 1);
                L.Add(Piece);
                Remainder := CopyStr(Remainder, DelimPos + StrLen(Delim), MaxStrLen(Remainder));
            end;
        until false;
    end;
}