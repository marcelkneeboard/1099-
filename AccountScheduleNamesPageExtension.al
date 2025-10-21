pageextension 50105 "Acc. Sched. Names Ext" extends "Account Schedule Names" //103
{
    actions
    {
        addlast(Navigation)
        {
            group(AccScheduleExt)
            {
                Caption = 'Account Schedule';

                action(EditAccountScheduleExt)
                {
                    ApplicationArea = All;
                    Caption = 'Edit Account Schedule';
                    Image = EditLines;
                    trigger OnAction()
                    begin
                        // Opens the standard Account Schedule page (exists in all versions).
                        PAGE.Run(PAGE::"Account Schedule");
                    end;
                }

                action(EditColumnLayoutSetupExt)
                {
                    ApplicationArea = All;
                    Caption = 'Edit Column Layout Setup';
                    Image = Setup;
                    trigger OnAction()
                    begin
                        // Opens the standard Column Layout page (exists in all versions).
                        PAGE.Run(PAGE::"Column Layout");
                    end;
                }

                action(AccountScheduleRolePartSetupExt)
                {
                    ApplicationArea = All;
                    Caption = 'Account Schedule Role Part Setup';
                    Image = Setup;
                    trigger OnAction()
                    begin
                        // Placeholder – replace with your custom page if you have one.
                        Message('TODO: Open Account Schedule Role Part Setup.');
                    end;
                }
            }
        }

        addlast(Processing)
        {
            action(OverviewExt)
            {
                ApplicationArea = All;
                Caption = 'Overview';
                Image = ViewDetails;
                trigger OnAction()
                begin
                    // Your environment likely doesn’t include the legacy "Account Schedule Overview".
                    // Uncomment ONE of the following once you confirm the actual page name in your system:

                    // PAGE.Run(PAGE::"Account Schedule Overview"); // Older versions
                    // PAGE.Run(PAGE::"Financial Report");          // Newer naming
                    // PAGE.Run(PAGE::"Financial Report Overview"); // Newer naming

                    Message('Overview page not available in this environment.');
                end;
            }
        }
    }
}