reportextension 50221 "IRS1099PrintRemitExt" extends "IRS 1099 Print"
{
    dataset
    {
        add(IRS1099FormDocHeader)
        {
            column(Recipient_Name; GetRecipientName(IRS1099FormDocHeader))
            {
            }

            column(Recipient_Address; GetRecipientAddress(IRS1099FormDocHeader))
            {
            }

            column(Recipient_City; GetRecipientCity(IRS1099FormDocHeader))
            {
            }

            column(Recipient_County; GetRecipientCounty(IRS1099FormDocHeader))
            {
            }

            column(Recipient_Country; GetRecipientCountry(IRS1099FormDocHeader))
            {
            }

            column(Recipient_Post_Code; GetRecipientPostCode(IRS1099FormDocHeader))
            {
            }

            column(Recipient_TIN; GetRecipientTIN(IRS1099FormDocHeader))
            {
            }

            column(Recipient_Account_Number; GetRecipientAccountNumber(IRS1099FormDocHeader))
            {
            }

            column(Recipient_Remit_to_Code; IRS1099FormDocHeader."Remit-to Code")
            {
            }
        }
    }

    local procedure GetRecipientName(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress.Name);

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(Vendor.Name);
    end;

    local procedure GetRecipientAddress(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(DelChr(RemitAddress.Address + ' ' + RemitAddress."Address 2", '>', ' '));

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(DelChr(Vendor.Address + ' ' + Vendor."Address 2", '>', ' '));
    end;

    local procedure GetRecipientCity(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress.City);

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(Vendor.City);
    end;

    local procedure GetRecipientCounty(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress.County);

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(Vendor.County);
    end;

    local procedure GetRecipientCountry(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress."Country/Region Code");

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(Vendor."Country/Region Code");
    end;

    local procedure GetRecipientPostCode(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress."Post Code");

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(Vendor."Post Code");
    end;

    local procedure GetRecipientTIN(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(ProtectVendorTIN(RemitAddress."1099 TIN"));

        if Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit(ProtectVendorTIN(Vendor."Federal ID No."));
    end;

    local procedure GetRecipientAccountNumber(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header"): Text
    var
        Vendor: Record Vendor;
        VendorBankAccount: Record "Vendor Bank Account";
        RemitAddress: Record "Remit Address";
    begin
        if GetRemitAddress(IRS1099FormDocHeader, RemitAddress) then
            exit(RemitAddress."1099 Account Number");

        if not Vendor.Get(IRS1099FormDocHeader."Vendor No.") then
            exit('');

        if Vendor."Preferred Bank Account Code" = '' then
            exit('');

        if VendorBankAccount.Get(
            Vendor."No.",
            Vendor."Preferred Bank Account Code")
        then
            exit(VendorBankAccount."Bank Account No.");
    end;

    local procedure GetRemitAddress(
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header";
        var RemitAddress: Record "Remit Address"): Boolean
    begin
        if IRS1099FormDocHeader."Remit-to Code" = '' then
            exit(false);

        exit(
            RemitAddress.Get(
                IRS1099FormDocHeader."Vendor No.",
                IRS1099FormDocHeader."Remit-to Code"));
    end;

    local procedure ProtectVendorTIN(TIN: Text): Text
    var
        IRSFormsSetup: Record "IRS Forms Setup";
    begin
        IRSFormsSetup.Get();

        if IRSFormsSetup."Protect TIN" in [
            IRSFormsSetup."Protect TIN"::"Protect TIN For Vendors and Company",
            IRSFormsSetup."Protect TIN"::"Protect TIN For Vendors"]
        then
            exit(GetProtectedTIN(TIN));

        exit(TIN);
    end;

    local procedure GetProtectedTIN(TIN: Text): Text
    begin
        if StrLen(TIN) <= 4 then
            exit(TIN);

        exit('****-' + CopyStr(TIN, StrLen(TIN) - 3, 4));
    end;
}