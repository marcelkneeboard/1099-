pageextension 50151 "Gen. Journal Import Ext" extends "General Journal"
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

                trigger OnAction()
                var
                    Importer: Codeunit "Purch. Journal Excel Import";
                    GenJnlBatch: Record "Gen. Journal Batch";
                    JnlTemplateName: Code[10];
                    JnlBatchName: Code[10];
                begin
                    // Import into the journal the user is currently in
                    CurrPage.GetRecord(Rec);
                    JnlTemplateName := Rec."Journal Template Name";
                    JnlBatchName := Rec."Journal Batch Name";

                    if (JnlTemplateName = '') or (JnlBatchName = '') then
                        Error('Open a journal batch first.');

                    Importer.ImportIntoJournal(JnlTemplateName, JnlBatchName);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}