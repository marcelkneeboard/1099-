tableextension 50212 "IRS1099FormDocHdrExt" extends "IRS 1099 Form Doc. Header"
{
    fields
    {
        field(50212; "Remit-to Code"; Code[20])
        {
            Caption = 'Remit-to Code';
            DataClassification = CustomerContent;
            TableRelation = "Remit Address".Code WHERE("Vendor No." = FIELD("Vendor No."));

            trigger OnValidate()
            var
                RemitAddress: Record "Remit Address";
            begin
                if "Remit-to Code" = '' then
                    exit;

                if RemitAddress.Get("Vendor No.", "Remit-to Code") then
                    "Vendor E-Mail" := RemitAddress."E-Mail";
            end;
        }
    }
}