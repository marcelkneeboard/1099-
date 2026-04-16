pageextension 50178 BlanketSalesOrdersExt extends "Blanket Sales Orders"
{
    actions
    {
        addafter("Make &Order")
        {
            action(MakeOrdersForFiltered)
            {
                ApplicationArea = All;
                Caption = 'Make Orders';
                Image = MakeOrder;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create sales orders for all blanket sales orders in the current filter.';

                trigger OnAction()
                var
                    BlanketSalesHeader: Record "Sales Header";
                    BlanketToOrder: Codeunit "Blanket Sales Order to Order";
                    NewSalesOrderHeader: Record "Sales Header";
                    CreatedCount: Integer;
                    OrderList: Text;
                begin
                    // Use the current page filters
                    BlanketSalesHeader.Copy(Rec);
                    BlanketSalesHeader.SetRange("Document Type", BlanketSalesHeader."Document Type"::"Blanket Order");

                    if not BlanketSalesHeader.FindSet() then
                        Error('There are no blanket sales orders in the current filter.');

                    if not Confirm(
                        'Create sales orders for all blanket sales orders in the current filter?',
                        false)
                    then
                        exit;

                    repeat
                        Clear(BlanketToOrder);
                        Clear(NewSalesOrderHeader);

                        BlanketToOrder.SetHideValidationDialog(true);

                        // Run the standard Make Order logic for this blanket order
                        if BlanketToOrder.Run(BlanketSalesHeader) then begin
                            BlanketToOrder.GetSalesOrderHeader(NewSalesOrderHeader);

                            if NewSalesOrderHeader."No." <> '' then begin
                                CreatedCount += 1;

                                if OrderList = '' then
                                    OrderList := NewSalesOrderHeader."No."
                                else
                                    OrderList += ', ' + NewSalesOrderHeader."No.";
                            end;
                        end;
                    until BlanketSalesHeader.Next() = 0;

                    if CreatedCount = 0 then
                        Message('No sales orders were created.')
                    else
                        Message(
                          '%1 sales order(s) created:%2%3',
                          CreatedCount,
                          '\',
                          OrderList);

                    CurrPage.Update(false);
                end;
            }
        }
    }
}