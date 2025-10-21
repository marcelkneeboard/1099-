pageextension 50961 "Sales Order Ext.CoverSheets" extends "Sales Order" //42
{
    actions
    {
        addlast(Processing)
        {
            action(SO_CoverSheets_Tabs)
            {
                Caption = 'Cover Sheets (Excel)';
                ApplicationArea = All;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SOHandlers: Codeunit "SO Action Handlers";
                begin
                    SOHandlers.RunCoverSheets_Tabs(Rec); // <-- must be this one
                end;
            }
        }
    }
}