pageextension 50760 "CompInfo MSDS Ext" extends "Company Information" //1
{
    layout
    {
        addlast(Content)
        {
            group(MSDSFastTab)
            {
                Caption = 'MSDS';

                field("MSDS Name"; Rec."MSDS Name") { }
                field("MSDS Name 2"; Rec."MSDS Name 2") { }
                field("MSDS Address"; Rec."MSDS Address") { }
                field("MSDS Address 2"; Rec."MSDS Address 2") { }
                field("MSDS City"; Rec."MSDS City") { }
                field("MSDS County"; Rec."MSDS County") { }
                field("MSDS Post Code"; Rec."MSDS Post Code") { }
                field("MSDS Country/Region Code"; Rec."MSDS Country/Region Code") { }

                field("MSDS Emergency Contact"; Rec."MSDS Emergency Contact") { }

                group(MSDSEmergency)
                {
                    Caption = 'Emergency';
                    field("MSDS Emergency Phone"; Rec."MSDS Emergency Phone") { }
                    field("MSDS Emergency Phone Hrs."; Rec."MSDS Emergency Phone Hrs.") { }
                }

                group(MSDSCustomerService)
                {
                    Caption = 'Customer Service';
                    field("MSDS Cust. Service Phone"; Rec."MSDS Cust. Service Phone") { }
                    field("MSDS Cust. Service Phone Hrs."; Rec."MSDS Cust. Service Phone Hrs.") { }
                }

                group(MSDSTransportation)
                {
                    Caption = 'Transportation';
                    field("MSDS Transportation Phone"; Rec."MSDS Transportation Phone") { }
                    field("MSDS Transportation Phone Hrs."; Rec."MSDS Transportation Phone Hrs.") { }
                    field("MSDS E-Mail"; Rec."MSDS E-Mail") { }
                    field("MSDS Web Site"; Rec."MSDS Web Site") { }
                }
            }

            group(TFFastTab)
            {
                Caption = 'TF';
                field("Document Address Footer"; Rec."Document Address Footer") { }
            }
        }
    }

    actions
    {
        // Put your actions under the Navigation area
        addlast(Navigation)
        {
            group(CompanyActions)
            {
                Caption = '&Company';

                action(ActResponsibilityCenters)
                {
                    Caption = 'Responsibility Centers';
                    // Run by ID so it compiles even if the page symbol doesn't exist.
                    trigger OnAction()
                    var
                        RespCenterPageId: Integer;
                    begin
                        // TODO: set the actual page ID here if available in your environment.
                        // For example, if your "Responsibility Centers" list page is ID 5714:
                        // RespCenterPageId := 5714;
                        RespCenterPageId := 0;

                        if RespCenterPageId > 0 then
                            PAGE.RUN(RespCenterPageId)
                        else
                            Message('Responsibility Centers page is not available in this environment.');
                    end;
                }

                separator(CompanySep1) { }

                action(ActOnlineMap)
                {
                    Caption = 'Online Map';

                    trigger OnAction()
                    var
                        MapUrl: Text;
                    begin
                        MapUrl := BuildMapUrl(
                          Rec.Name,
                          Rec.Address,
                          Rec."Address 2",
                          Rec.City,
                          Rec."County",
                          Rec."Post Code",
                          Rec."Country/Region Code");

                        if MapUrl <> '' then
                            Hyperlink(MapUrl);
                    end;
                }

                separator(CompanySep2) { }

                action(ActAccountIdentifier)
                {
                    Caption = 'Account Identifier';
                    trigger OnAction()
                    begin
                        // If your "Company Information" table has an "Account Identifier" field,
                        // you can display it here. Left as a safe placeholder:
                        // Message('Account Identifier: %1', Rec."Account Identifier");
                        Message('Account Identifier action clicked.');
                    end;
                }
            }
        }
    }

    local procedure BuildMapUrl(NameTxt: Text; Addr1: Text; Addr2: Text; CityTxt: Text; StateTxt: Text; PostCode: Text; CountryTxt: Text): Text
    var
        FullAddr: Text;
    begin
        FullAddr :=
          StrSubstNo('%1, %2 %3, %4 %5, %6',
            JoinNonEmpty(',', NameTxt, Addr1, Addr2),
            CityTxt, StateTxt,
            PostCode,
            CountryTxt);

        FullAddr := UrlEncode(FullAddr);
        exit(StrSubstNo('https://www.bing.com/maps?q=%1', FullAddr));
    end;

    local procedure JoinNonEmpty(Separator: Text; Part1: Text; Part2: Text; Part3: Text): Text
    var
        Parts: List of [Text];
        OutTxt: Text;
        P: Text;
        First: Boolean;
        T: Text;
    begin
        T := TrimTxt(Part1);
        if T <> '' then Parts.Add(T);
        T := TrimTxt(Part2);
        if T <> '' then Parts.Add(T);
        T := TrimTxt(Part3);
        if T <> '' then Parts.Add(T);

        First := true;
        foreach P in Parts do begin
            if not First then
                OutTxt += Separator + ' ';
            OutTxt += P;
            First := false;
        end;

        exit(OutTxt);
    end;

    local procedure TrimTxt(Value: Text): Text
    begin
        // Remove leading and trailing spaces
        exit(DelChr(Value, '=', ' '));
    end;

    local procedure UrlEncode(Value: Text): Text
    var
        i: Integer;
        c: Char;
        Hex: Text[2];
        OutTxt: Text;
    begin
        // Simple URL encoder (ASCII-safe)
        for i := 1 to StrLen(Value) do begin
            c := Value[i];
            case c of
                'A' .. 'Z',
                'a' .. 'z',
                '0' .. '9',
                '-', '_', '.', '~':
                    OutTxt += Format(c);
                ' ':
                    OutTxt += '+';
                else begin
                    Hex := LowerCase(CopyStr(Format(c, 0, '<Hex>'), 2, 2));
                    OutTxt += '%' + Hex;
                end;
            end;
        end;
        exit(OutTxt);
    end;
}