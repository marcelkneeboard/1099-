pageextension 50120 "NAVT Sales Order Ext" extends "Sales Order"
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
                    PickMgt: Codeunit "NAVT Pick Management";
                    PickHeader: Record "NAVT Pick Header";
                begin
                    PickHeader := PickMgt.CreatePickFromSalesOrder(Rec);
                    Page.Run(Page::"NAVT Pick Card", PickHeader);
                end;
            }
        }
    }
}