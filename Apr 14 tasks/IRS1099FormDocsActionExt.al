pageextension 50218 "IRS1099FormDocsActionExt" extends "IRS 1099 Form Documents"
{
    actions
    {
        addlast(Processing)
        {
            action(CreateFormsByRemitToCode)
            {
                ApplicationArea = All;
                Caption = 'Create Forms by Remit-to Code';
                Image = CreateDocument;
                ToolTip = 'Creates IRS 1099 form documents separately by Vendor Remit-to Code.';

                trigger OnAction()
                var
                    IRS1099CreateRemitForms: Report "IRS 1099 Create Remit Forms";
                begin
                    IRS1099CreateRemitForms.RunModal();
                end;
            }
        }
    }
}