tableextension 50216 "IRS1099AdjExt" extends "IRS 1099 Vendor Form Box Adj."
{
    fields
    {
        field(50216; "Remit-to Code"; Code[20])
        {
            Caption = 'Remit-to Code';
            DataClassification = CustomerContent;
            TableRelation = "Remit Address".Code WHERE("Vendor No." = FIELD("Vendor No."));

            trigger OnValidate()
            begin
                UpdateRemitToAdjustmentAmount();
            end;
        }

        modify(Amount)
        {
            trigger OnAfterValidate()
            begin
                UpdateRemitToAdjustmentAmount();
            end;
        }
    }

    local procedure UpdateRemitToAdjustmentAmount()
    var
        IRS1099FormDocHeader: Record "IRS 1099 Form Doc. Header";
        IRS1099FormDocLine: Record "IRS 1099 Form Doc. Line";
    begin
        if "Vendor No." = '' then
            exit;

        if "Remit-to Code" = '' then
            exit;

        IRS1099FormDocHeader.Reset();
        IRS1099FormDocHeader.SetRange("Period No.", "Period No.");
        IRS1099FormDocHeader.SetRange("Vendor No.", "Vendor No.");
        IRS1099FormDocHeader.SetRange("Form No.", "Form No.");
        IRS1099FormDocHeader.SetRange("Remit-to Code", "Remit-to Code");

        if IRS1099FormDocHeader.FindSet() then
            repeat
                IRS1099FormDocLine.Reset();
                IRS1099FormDocLine.SetRange("Document ID", IRS1099FormDocHeader.ID);

                if IRS1099FormDocLine.FindSet() then
                    repeat
                        IRS1099FormDocLine.Validate("Adjustment Amount", Amount);
                        IRS1099FormDocLine.Modify(true);
                    until IRS1099FormDocLine.Next() = 0;
            until IRS1099FormDocHeader.Next() = 0;
    end;
}