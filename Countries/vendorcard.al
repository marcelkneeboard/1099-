pageextension 50810 "Vendor Card Ext" extends "Vendor Card" //26
{
    layout
    {
        addlast(Content)
        {
            // --- Communication (custom-only) ---
            group(Ext_Communication)
            {
                Caption = 'Communication';
                field("E-Mail 2"; Rec."E-Mail 2")
                {
                    ApplicationArea = All;
                }
            }

            // --- Invoicing (additional/custom) ---
            group(Ext_InvoicingAddl)
            {
                Caption = 'Additional Invoicing';
                field("Minimum Order Basis"; Rec."Minimum Order Basis")
                {
                    ApplicationArea = All;
                }
                field("Minimum Order Unit of Measure"; Rec."Minimum Order Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("Minimum Order Amount"; Rec."Minimum Order Amount")
                {
                    ApplicationArea = All;
                }
            }

            // --- Payments (placeholder for future custom fields) ---
            group(Ext_PaymentsAddl)
            {
                Caption = 'Additional Payments';
                // Add custom payment fields here if you introduce any new ones later.
            }

            // --- Receiving (additional/custom) ---
            group(Ext_ReceivingAddl)
            {
                Caption = 'Additional Receiving';
                field("Default Delivery Route No."; Rec."Default Delivery Route No.")
                {
                    ApplicationArea = All;
                }
            }

            // --- Commodity (custom block) ---
            group(Ext_Commodity)
            {
                Caption = 'Commodity';
                field("Commodity Vendor Type"; Rec."Commodity Vendor Type")
                {
                    ApplicationArea = All;
                }
                field("Commodity Invoicing Frequency"; Rec."Commodity Invoicing Frequency")
                {
                    ApplicationArea = All;
                }
                field("Comm. Adv. Payment Type"; Rec."Comm. Adv. Payment Type")
                {
                    ApplicationArea = All;
                }
                field("Comm. Adv. Payment Amount"; Rec."Comm. Adv. Payment Amount")
                {
                    ApplicationArea = All;
                }
                field("Comm. Rcpt. Lot Nos."; Rec."Comm. Rcpt. Lot Nos.")
                {
                    ApplicationArea = All;
                }
                field("Producer Zone Code"; Rec."Producer Zone Code")
                {
                    ApplicationArea = All;
                }
                field("Total Maintenance Cost"; Rec."Total Maintenance Cost")
                {
                    ApplicationArea = All;
                }
            }

            // --- Additional Foreign Trade (do NOT re-add fields already on base page) ---
            group(Ext_ForeignTradeAddl)
            {
                Caption = 'Additional Foreign Trade';
                // NOTE: Do not add Bank Communication / Check Date Format / Check Date Separator here
                // because they already exist on the base Vendor Card and cause duplicates.
            }

            // --- EDI (custom block) ---
            group(Ext_EDI)
            {
                Caption = 'EDI';
                field("EDI Vendor"; Rec."EDI Vendor")
                {
                    ApplicationArea = All;
                }
                field("EDI Version"; Rec."EDI Version")
                {
                    ApplicationArea = All;
                }
                field("EDI Vendor ID"; Rec."EDI Vendor ID")
                {
                    ApplicationArea = All;
                }
                field("EDI Send EDI ID"; Rec."EDI Send EDI ID")
                {
                    ApplicationArea = All;
                }
                field("EDI ID"; Rec."EDI ID")
                {
                    ApplicationArea = All;
                }
                field("EDI Qualifier"; Rec."EDI Qualifier")
                {
                    ApplicationArea = All;
                }
                field("EDI Group ID"; Rec."EDI Group ID")
                {
                    ApplicationArea = All;
                }
                field("EDI Send GTIN"; Rec."EDI Send GTIN")
                {
                    ApplicationArea = All;
                }
                field("EDI Export Doc. Path"; Rec."EDI Export Doc. Path")
                {
                    ApplicationArea = All;
                }
                field("Export Start Date"; Rec."Export Start Date")
                {
                    ApplicationArea = All;
                }
                field("EDI Import Path"; Rec."EDI Import Path")
                {
                    ApplicationArea = All;
                }
                field("FTP Site"; Rec."FTP Site")
                {
                    ApplicationArea = All;
                }
                field("FTP User Name"; Rec."FTP User Name")
                {
                    ApplicationArea = All;
                }
                field("FTP Password"; Rec."FTP Password")
                {
                    ApplicationArea = All;
                }
                field("Upload Path"; Rec."Upload Path")
                {
                    ApplicationArea = All;
                }
                field("Download Path"; Rec."Download Path")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}