codeunit 53745 "Send EDI PO" //7030
{
    // Minimal stub used by the Purchase Order page action.
    // No dependencies beyond standard "Purchase Header".

    procedure SendSingleDoc(var SinglePurchHeader: Record "Purchase Header")
    begin
        // Basic sanity check so the action gives a helpful message.
        if SinglePurchHeader."No." = '' then
            Error('No Purchase Order selected.');

        // TODO: replace this with your real export logic when ready.
        Message('Stub: would send EDI 850 for PO %1', SinglePurchHeader."No.");
    end;
}
