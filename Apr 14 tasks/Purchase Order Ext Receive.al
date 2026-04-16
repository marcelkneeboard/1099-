pageextension 50945 "NAVT Purchase Order Ext" extends "Purchase Order"
{
    actions
    {
        addlast(Processing)
        {
            action("Create Receive Document")
            {
                ApplicationArea = All;
                Caption = 'Create Receive Document';
                Image = CreateDocument;

                trigger OnAction()
                var
                    ReceiveMgt: Codeunit "NAVT PO Receive Mgt";
                    ReceiveHeader: Record "NAVT PO Receive Header";
                begin
                    ReceiveHeader := ReceiveMgt.CreateReceiveFromPurchaseOrder(Rec);
                    Page.Run(Page::"NAVT PO Receive Card", ReceiveHeader);
                end;
            }
        }
    }
}