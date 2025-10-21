pageextension 50763 "Shipment Methods Ext" extends "Shipment Methods" //11
{
    layout
    {
        // No layout changes. Re-adding fields would cause duplicate control errors.
    }

    actions
    {
        // Add the requested "T&ranslation" action to a safe action area
        addlast(Processing)
        {
            action(ActTranslation)
            {
                Caption = 'T&ranslation';

                trigger OnAction()
                var
                    // If you have a specific translations page, set it here, e.g.:
                    // TransPageId: Integer := Page::"Shipment Method Translations";
                    TransPageId: Integer;
                begin
                    if TransPageId > 0 then
                        PAGE.RUN(TransPageId)
                    else
                        Message('A dedicated Translation page is not specified for Shipment Methods in this environment.');
                end;
            }
        }
    }
}