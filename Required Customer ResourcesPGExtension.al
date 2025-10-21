pageextension 50040 "Required CustomerResourcesExt" extends "Required Customer Resources" //50004
{
    // No layout changes to avoid "control already defined" errors.

    actions
    {
        // Put a useful action at the end of the Processing/action area
        addlast(Processing)
        {
            action(OpenResourceCard)
            {
                ApplicationArea = All;
                Caption = 'Resource Card';
                Image = Resource;

                trigger OnAction()
                var
                    Res: Record Resource;
                begin
                    if Rec."Resource No." = '' then
                        exit;

                    if Res.Get(Rec."Resource No.") then
                        Page.Run(Page::"Resource Card", Res);
                end;
            }
        }
    }
}