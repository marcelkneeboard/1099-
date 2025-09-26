page 50005 "Country Registration"
{
    PageType = List;
    SourceTable = "CR Country Registration";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'Group';

                field(Active; Rec.Active) { ApplicationArea = All; Caption = 'Active'; }
                field("Country Code"; Rec."Country Code") { ApplicationArea = All; Caption = 'Country Code'; }
                field("Date of Registration"; Rec."Date of Registration") { ApplicationArea = All; Caption = 'Date of Registration'; }
                field("Registration Expiration"; Rec."Registration Expiration")
                { ApplicationArea = All; Caption = 'Registration Expiration'; }
                field("Registered by"; Rec."Registered by") { ApplicationArea = All; Caption = 'Registered By'; }
                field("Registration No."; Rec."Registration No.") { ApplicationArea = All; Caption = 'Registration No.'; }

                field("Receipt No. 1"; Rec."Receipt No. 1") { ApplicationArea = All; Caption = 'Receipt No. 1'; }
                field("Receipt No. 2"; Rec."Receipt No. 2") { ApplicationArea = All; Caption = 'Receipt No. 2'; }
                field("Receipt No. 3"; Rec."Receipt No. 3") { ApplicationArea = All; Caption = 'Receipt No. 3'; }
                field("Receipt No. 4"; Rec."Receipt No. 4") { ApplicationArea = All; Caption = 'Receipt No. 4'; }
                field("Receipt No. 5"; Rec."Receipt No. 5") { ApplicationArea = All; Caption = 'Receipt No. 5'; }
                field("Receipt No. 6"; Rec."Receipt No. 6") { ApplicationArea = All; Caption = 'Receipt No. 6'; }
                field("Receipt No. 7"; Rec."Receipt No. 7") { ApplicationArea = All; Caption = 'Receipt No. 7'; }
                field("Receipt No. 8"; Rec."Receipt No. 8") { ApplicationArea = All; Caption = 'Receipt No. 8'; }
                field("Receipt No. 9"; Rec."Receipt No. 9") { ApplicationArea = All; Caption = 'Receipt No. 9'; }
                field("Receipt No. 10"; Rec."Receipt No. 10") { ApplicationArea = All; Caption = 'Receipt No. 10'; }

                field("Preference Criterion"; Rec."Preference Criterion") { ApplicationArea = All; Caption = 'Preference Criterion'; }
                field("Trade Agreement"; Rec."Trade Agreement") { ApplicationArea = All; Caption = 'Trade Agreement'; }
                field("Need Labels"; Rec."Need Labels") { ApplicationArea = All; Caption = 'Need Labels'; }
            }

            group(ItemsAndCustomers)
            {
                Caption = 'Related';

                // IMPORTANT: reference the ListPart by ID 50006 (SourceTable = CR Country Reg. Detail)
                part(Items; 50698)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    SubPageLink = "Country Code" = FIELD("Country Code"),
                                  "Registration No." = FIELD("Registration No."),
                                  Type = CONST(Item);
                }

                // IMPORTANT: reference the ListPart by ID 50007 (SourceTable = CR Country Reg. Detail)
                part(Customers; 50975)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    SubPageLink = "Country Code" = FIELD("Country Code"),
                                  "Registration No." = FIELD("Registration No."),
                                  Type = CONST(Customer);
                }
            }
        }

        area(factboxes)
        {
            // Remove this block if another extension already adds Notes on this page.
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("O&rder")
            {
                Caption = 'O&rder';

                action(CreateCountryRegistration)
                {
                    Caption = 'Create Country Registration';
                    ApplicationArea = All;
                    Image = NewDocument;
                    trigger OnAction()
                    begin
                        Message('Create Country Registration for %1', Rec."Country Code");
                    end;
                }

                action(AddCustomerItem)
                {
                    Caption = 'Add Customer/Item to Country Registration';
                    ApplicationArea = All;
                    Image = Add;
                    trigger OnAction()
                    begin
                        Message('Add Customer/Item to Country Registration %1', Rec."Country Code");
                    end;
                }

                action(CreateExcel)
                {
                    Caption = 'Create Excel';
                    ApplicationArea = All;
                    Image = Export;
                    trigger OnAction()
                    begin
                        Message('Export to Excel for %1', Rec."Country Code");
                    end;
                }
            }
        }
    }
}