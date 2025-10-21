page 50970 "Required Customer Resources" //50004
{
    PageType = List;
    SourceTable = "Required Customer Resource";
    ApplicationArea = All;
    Caption = 'Required Customer Resources';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        UpdateDescription();
                    end;
                }
                field(ShowDescription; ShowDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateDescription();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateDescription();
    end;

    local procedure UpdateDescription()
    var
        Res: Record Resource;
    begin
        Clear(ShowDescription);
        if Res.Get(Rec."Resource No.") then
            ShowDescription := Res.Name; // show Resource name as the description
    end;

    var
        ShowDescription: Text[100];
}