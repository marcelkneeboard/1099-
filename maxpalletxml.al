xmlport 50005 "Update Max Pallets"
{
    Caption = 'Update Max Pallets';
    Direction = Import;
    Format = Xml;
    Encoding = UTF8;
    UseRequestPage = false;

    schema
    {
        // Root node
        textelement(PriceImport)
        {
            // Loop node (per your spec, using table Integer as the data source)
            tableelement(Integer; Integer)
            {
                AutoSave = false; // we’re not inserting Integer records

                // Child nodes (text elements)
                textelement(ItemNo) { }
                textelement(VendorNo) { }

                // Place your update logic here
                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                // Add any other tables you plan to update (e.g., a custom Item/Vendor mapping, etc.)
                begin
                    // Example: find the item by ItemNo (if you later add a <MaxPallets> node, update it here)
                    if Item.Get(ItemNo) then begin
                        // TODO: Add your update(s), e.g.:
                        // Item.Validate("Max Pallets", MaxPalletsValue);  // <- when you add that element
                        // Item.Modify(true);
                    end;

                    // If VendorNo is needed, you can look up Vendor or an Item/Vendor link here.
                    // (Add your custom logic depending on where "Max Pallets" lives.)
                end;
            }
        }
    }

    // Optional: add a request page later if you want parameters/pickers
    requestpage { }
}