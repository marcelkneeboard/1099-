pageextension 50761 "Payment Terms Ext" extends "Payment Terms" //4
{
    layout
    {
        // No layout changes here on purpose.
        // The standard "Payment Terms" page already shows all fields you pasted.
        // Re-adding them in a page extension would cause “Field already defined” errors.
    }

    actions
    {
        // Add the Translation action (safe target area for most list pages is Processing)
        addlast(Processing)
        {
            action(ActTranslation)
            {
                Caption = 'T&ranslation';

                trigger OnAction()
                var
                    TranslationsPageId: Integer;
                begin
                    // If you have a specific translations page, put its ID below.
                    // Otherwise we show a friendly message.
                    TranslationsPageId := 0;

                    if TranslationsPageId > 0 then
                        PAGE.RUN(TranslationsPageId)
                    else
                        Message('A dedicated Translation page for Payment Terms is not available in this environment.');
                end;
            }
        }
    }
}