codeunit 50932 "GL Setup Currency Install"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        GLSetup: Record "General Ledger Setup";
    begin
        if not GLSetup.Get() then begin
            GLSetup.Init();
            GLSetup.Insert(true);
        end;

        GLSetup.Validate("LCY Code", 'USD');
        GLSetup.Validate("Local Currency Symbol", '$');
        GLSetup.Validate("Local Currency Description", 'US Dollar');
        GLSetup.Modify(true);
    end;
}