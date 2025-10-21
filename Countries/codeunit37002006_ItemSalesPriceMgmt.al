codeunit 50489




 "Item Sales Price Mgmt." //37002006
{
    procedure SetCustItemPriceGroup(var CustomerPriceGroup: Code[10]; CustomerNo: Code[20]; ItemCategoryCode: Code[10]; ProductGroupCode: Code[10])
    var
        Customer: Record Customer;
    begin
        // Fallback: use the customer's own price group if present
        if (CustomerNo <> '') and Customer.Get(CustomerNo) then
            if Customer."Customer Price Group" <> '' then
                CustomerPriceGroup := Customer."Customer Price Group";
    end;

    procedure SetCustItemDiscGroup(var CustomerDiscGroup: Code[10]; CustomerNo: Code[20]; ItemCategoryCode: Code[10]; ProductGroupCode: Code[10])
    var
        Customer: Record Customer;
    begin
        // Fallback: use the customer's discount group if present
        if (CustomerNo <> '') and Customer.Get(CustomerNo) then
            if Customer."Customer Disc. Group" <> '' then
                CustomerDiscGroup := Customer."Customer Disc. Group";
    end;
}