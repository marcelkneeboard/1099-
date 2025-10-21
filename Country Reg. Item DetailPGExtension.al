pageextension 50152 "CountryRegItemDetailExt" extends 50151 //50151
{
    layout
    {
        addlast(Content)
        {
            group("Extension Info")
            {
                Caption = 'Extension Info';
                field(ExtNote; ExtNote)
                {
                    ApplicationArea = All;
                    Caption = 'Note';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(ExtSayHi)
            {
                ApplicationArea = All;
                Caption = 'Say Hi';
                Image = Info;

                trigger OnAction()
                begin
                    Message('Hello from Country Reg. Item Detail extension.');
                end;
            }
        }
    }

    var
        ExtNote: Label 'This area was added by an extension.';
}