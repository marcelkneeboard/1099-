pageextension 50437 "GL Setup Currency Lock" extends "General Ledger Setup"
{
    layout
    {
        modify("LCY Code")
        {
            Editable = false;
        }

        modify("Local Currency Symbol")
        {
            Editable = false;
        }

        modify("Local Currency Description")
        {
            Editable = false;
        }
    }

    trigger OnOpenPage()
    begin
        SetHardcodedCurrency();
    end;

    local procedure SetHardcodedCurrency()
    var
        GLSetup: Record "General Ledger Setup";
    begin
        if not GLSetup.Get() then
            exit;

        GLSetup.Validate("LCY Code", 'USD');
        GLSetup.Validate("Local Currency Symbol", '$');
        GLSetup.Validate("Local Currency Description", 'US Dollar');
        GLSetup.Modify(true);
    end;
}