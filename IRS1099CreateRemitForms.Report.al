report 50220 "IRS 1099 Create Remit Forms"
{
    Caption = 'IRS 1099 Create Forms by Remit-to';
    ProcessingOnly = true;
    ApplicationArea = BasicCA, BasicUS;
    UsageCategory = None;

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(Period; PeriodNo)
                    {
                        ApplicationArea = BasicCA, BasicUS;
                        Caption = 'Period';
                        ToolTip = 'Specifies the IRS reporting period for which Remit-to form documents will be created.';
                        TableRelation = "IRS Reporting Period";

                        trigger OnValidate()
                        begin
                            FormNo := '';
                        end;
                    }

                    field(Vendor; VendorNo)
                    {
                        ApplicationArea = BasicCA, BasicUS;
                        Caption = 'Vendor No.';
                        ToolTip = 'Specifies a vendor. Leave blank to process all applicable vendors.';
                        TableRelation = Vendor."No.";
                    }

                    field(Form; FormNo)
                    {
                        ApplicationArea = BasicCA, BasicUS;
                        Caption = 'Form No.';
                        ToolTip = 'Specifies an IRS 1099 form. Leave blank to process all applicable forms.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            IRS1099Form: Record "IRS 1099 Form";
                            IRS1099FormsPage: Page "IRS 1099 Forms";
                        begin
                            if PeriodNo = '' then
                                Error(PeriodRequiredErr);

                            IRS1099Form.SetRange("Period No.", PeriodNo);

                            IRS1099FormsPage.SetTableView(IRS1099Form);
                            IRS1099FormsPage.LookupMode(true);

                            if IRS1099FormsPage.RunModal() = Action::LookupOK then begin
                                IRS1099FormsPage.GetRecord(IRS1099Form);
                                FormNo := IRS1099Form."No.";
                                exit(true);
                            end;

                            exit(false);
                        end;

                        trigger OnValidate()
                        var
                            IRS1099Form: Record "IRS 1099 Form";
                        begin
                            if FormNo = '' then
                                exit;

                            if PeriodNo = '' then
                                Error(PeriodRequiredErr);

                            IRS1099Form.Get(PeriodNo, FormNo);
                        end;
                    }

                    field(ReplaceExisting; Replace)
                    {
                        ApplicationArea = BasicCA, BasicUS;
                        Caption = 'Replace';
                        ToolTip = 'Specifies whether existing open Remit-to form documents should be replaced.';
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if PeriodNo = '' then
            Error(PeriodRequiredErr);
    end;

    trigger OnPostReport()
    var
        IRS1099RemitCreateForms: Codeunit "IRS1099 Remit Create Forms";
    begin
        IRS1099RemitCreateForms.CreateRemitForms(
            PeriodNo,
            VendorNo,
            FormNo,
            Replace);
    end;

    procedure InitializeRequest(
        NewPeriodNo: Code[20];
        NewVendorNo: Code[20];
        NewFormNo: Code[20];
        NewReplace: Boolean)
    begin
        PeriodNo := NewPeriodNo;
        VendorNo := NewVendorNo;
        FormNo := NewFormNo;
        Replace := NewReplace;
    end;

    var
        PeriodNo: Code[20];
        VendorNo: Code[20];
        FormNo: Code[20];
        Replace: Boolean;
        PeriodRequiredErr: Label 'You must specify an IRS reporting period.';
}