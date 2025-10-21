pageextension 50153 "CountryRegCustDetailExt" extends 50152 //50152
{
    actions
    {
        addlast(Processing)
        {
            action(UpdateCountryRegCustDetail)
            {
                ApplicationArea = All;
                Caption = 'Update';
                Image = Refresh;

                trigger OnAction()
                begin
                    // TODO: replace with your real logic (e.g., call a codeunit)
                    Message('Update executed for Country Reg. Customer Detail.');
                end;
            }
        }
    }
}