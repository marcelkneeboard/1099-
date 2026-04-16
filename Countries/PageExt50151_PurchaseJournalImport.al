pageextension 50154 "Purch. Journal Import Ext" extends "Purchase Journal"
{
    actions
    {
        addlast(Processing)
        {
            action(ImportPurchJournalExcel)
            {
                Caption = 'Import Purchase Journal Excel';
                Image = Import;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Importer: Codeunit "Purch. Journal Excel Import";
                    JnlTemplateName: Code[10];
                    JnlBatchName: Code[10];
                begin
                    // Get the journal batch the user is currently in
                    CurrPage.GetRecord(Rec);

                    JnlTemplateName := Rec."Journal Template Name";
                    JnlBatchName := Rec."Journal Batch Name";

                    if (JnlTemplateName = '') or (JnlBatchName = '') then
                        Error('Open a Purchase Journal batch first.');

                    Importer.ImportIntoJournal(JnlTemplateName, JnlBatchName);

                    CurrPage.Update(false);
                end;
            }
        }
    }
}