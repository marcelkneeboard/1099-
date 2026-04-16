pageextension 50000 "Payment Journal  CIBC" extends "Payment Journal"
{
    actions
    {
        addlast(Processing)
        {
            action("Export CIBC ")
            {
                Caption = 'Export CIBC ';
                Image = ExportFile;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Export: Codeunit "CIBC  Export";
                begin
                    Export.ExportFromPaymentJournal(Rec);
                end;
            }
        }
    }
}