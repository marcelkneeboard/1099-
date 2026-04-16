pageextension 50121 "NAVT Sales Order List Ext" extends "Sales Order List"
{
    actions
    {
        addlast(Processing)
        {
            action("Create Pick Document")
            {
                ApplicationArea = All;
                Caption = 'Create Pick Document';
                Image = CreateDocument;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    PickMgt: Codeunit "NAVT Pick Management";
                    PickHeader: Record "NAVT Pick Header";
                begin
                    CurrPage.SetSelectionFilter(SalesHeader);
                    if SalesHeader.FindFirst() then begin
                        PickHeader := PickMgt.CreatePickFromSalesOrder(SalesHeader);
                        Page.Run(Page::"NAVT Pick Card", PickHeader);
                    end;
                end;
            }
        }
    }
}