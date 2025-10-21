codeunit 50015 "Auto-Purchase Order Receiving"
{
    procedure Run(var Rec: Record "Purchase Header")
    begin
        PurchHeader.Copy(Rec);
        if not CodeTry() then
            Error(GetLastErrorText());
        Rec := PurchHeader;
    end;

    procedure Preview(var PurchaseHeader: Record "Purchase Header")
    begin
        PreviewMode := true;
        PurchHeader.Copy(PurchaseHeader);
        // Try to run posting in preview mode; if it errors, show the error
        if not CodeTry() then
            Error(GetLastErrorText());
    end;

    var
        PurchHeader: Record "Purchase Header";
        PurchSetup: Record "Purchases & Payables Setup";
        PurchPost: Codeunit "Purch.-Post";

        // flags
        PreviewMode: Boolean;
        Ship: Boolean;
        Receive: Boolean;
        Invoice: Boolean;

        // UI
        Selection: Integer;
        Text001: Label 'Do you want to post the %1?';
        Text002: Label 'Ship only,Invoice only,Ship and Invoice';

    [TryFunction]
    local procedure CodeTry()
    begin
        if not PreviewMode then begin
            // --- Non-preview (actual posting) ---
            case PurchHeader."Document Type" of
                PurchHeader."Document Type"::Order:
                    begin
                        // Auto-receive orders (no dialog)
                        Ship := false;
                        Receive := true;
                        Invoice := false;

                        PurchHeader.Validate("Receive", Receive);
                        PurchHeader.Validate("Invoice", Invoice);
                    end;

                PurchHeader."Document Type"::"Return Order":
                    begin
                        // Let the user choose for Return Orders
                        Selection := StrMenu(Text002, 3); // default 3 = Ship and Invoice
                        if Selection = 0 then
                            exit; // user canceled -> no error, TryFunction returns true

                        Ship := Selection in [1, 3];
                        Invoice := Selection in [2, 3];
                        Receive := false;

                        PurchHeader.Validate("Ship", Ship);
                        PurchHeader.Validate("Invoice", Invoice);
                    end;

                else begin
                    if not Confirm(Text001, false, Format(PurchHeader."Document Type")) then
                        exit; // canceled, no error
                    Ship := false;
                    Receive := false;
                    Invoice := true;

                    PurchHeader.Validate("Invoice", true);
                end;
            end;

            PurchHeader."Print Posted Documents" := false;

            // Post directly (no job-queue dependency)
            Codeunit.Run(Codeunit::"Purch.-Post", PurchHeader);

        end else begin
            // --- Preview mode ---
            PurchPost.SetPreviewMode(true);

            case PurchHeader."Document Type" of
                PurchHeader."Document Type"::Order:
                    begin
                        Ship := false;
                        Receive := true;
                        Invoice := true; // show full impact in preview
                        PurchHeader.Validate("Receive", Receive);
                        PurchHeader.Validate("Invoice", Invoice);
                    end;

                PurchHeader."Document Type"::"Return Order":
                    begin
                        Ship := true;
                        Invoice := true;
                        Receive := false;
                        PurchHeader.Validate("Ship", Ship);
                        PurchHeader.Validate("Invoice", Invoice);
                    end;

                else begin
                    Ship := false;
                    Receive := false;
                    Invoice := true;
                    PurchHeader.Validate("Invoice", true);
                end;
            end;

            PurchPost.Run(PurchHeader);
        end;
    end;
}