pageextension 50192 "ShipToAddress Ext" extends "Ship-to Address" //300
{
    layout
    {
        // Add our custom section at the end of Content (no duplicate base fields)
        addlast(Content)
        {
            group(ShipTo_Custom)
            {
                Caption = 'Additional Ship-to Fields';

                // 🔹 Uncomment only if these fields exist on your Ship-to Address table
                // field("Default Delivery Route No."; Rec."Default Delivery Route No.") { ApplicationArea = All; }
                // field("Default Delivery Stop No."; Rec."Default Delivery Stop No.")   { ApplicationArea = All; }
                // field(SED; Rec.SED)                                                  { ApplicationArea = All; }
                // field("EDI Ship-to ID"; Rec."EDI Ship-to ID")                        { ApplicationArea = All; }
            }
        }

        // Valid system parts in recent versions: Links, Notes, MyNotes, Outlook.
        addlast(FactBoxes)
        {
            systempart(Links; Links) { ApplicationArea = All; }
            systempart(Notes; Notes) { ApplicationArea = All; }
        }
    }

    actions
    {
        addlast(Processing)
        {
            group(AddressActionsExt)
            {
                Caption = '&Address';

                action(MSDSDistributionExt)
                {
                    Caption = 'MSDS &Distribution';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: MSDS Distribution for %1', Rec.Code);
                    end;
                }

                action(DeliveryRoutingMatrixExt)
                {
                    Caption = 'Delivery Routing Matrix';
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Message('TODO: Open Delivery Routing Matrix for %1', Rec.Code);
                    end;
                }

                action(OnlineMapExt)
                {
                    Caption = 'Online Map';
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        Addr: Text;
                        Url: Text;
                    begin
                        // Build a simple query string for maps. (Keeps it dependency-free.)
                        Addr := DelChr(Format(Rec.Name + ', ' + Rec.Address + ', ' + Rec.City + ' ' + Rec."Post Code" + ', ' + Rec."Country/Region Code"), '<>', ' ');
                        // Bing
                        Url := 'https://www.bing.com/maps?q=' + Addr;
                        // (If you prefer Google, comment the line above and use this:)
                        // Url := 'https://www.google.com/maps/search/?api=1&query=' + Addr;

                        Hyperlink(Url);
                    end;
                }
            }
        }
    }
}