page 50053 "Export Document Header"
{
    PageType = Card;
    SourceTable = "Export Document Header";
    Caption = 'Export Document Header';
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Document No."; Rec."Document No.") { ApplicationArea = All; ToolTip = 'Specifies the document number.'; }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.") { ApplicationArea = All; ToolTip = 'Specifies the sell-to customer number.'; }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name") { ApplicationArea = All; ToolTip = 'Specifies the sell-to customer name.'; }
                field("Date of Request"; Rec."Date of Request") { ApplicationArea = All; ToolTip = 'Specifies the date of the request.'; }
                field("Country of Destination"; Rec."Country of Destination") { ApplicationArea = All; ToolTip = 'Specifies the destination country.'; }
                field("Country of Final Destination"; Rec."Country of Final Destination") { ApplicationArea = All; ToolTip = 'Specifies the final destination country.'; }
                field("Applicant Printed Name"; Rec."Applicant Printed Name") { ApplicationArea = All; ToolTip = 'Specifies the printed name of the applicant.'; }
                field("Official Printed Name-Title"; Rec."Official Printed Name-Title") { ApplicationArea = All; ToolTip = 'Specifies the official’s printed name and title.'; }
            }

            group(FSIS9060_6)
            {
                Caption = 'FSIS Form 9060-6';

                field("Application Type"; Rec."Application Type") { ApplicationArea = All; ToolTip = 'Specifies the application type.'; }
                field("Certificate No."; Rec."Certificate No.") { ApplicationArea = All; ToolTip = 'Specifies the certificate number.'; }
                field("Shipment Type"; Rec."Shipment Type") { ApplicationArea = All; ToolTip = 'Specifies the type of shipment.'; }
                field("Export Est. No."; Rec."Export Est. No.") { ApplicationArea = All; ToolTip = 'Specifies the export establishment number.'; }
                field("Export Mark"; Rec."Export Mark") { ApplicationArea = All; ToolTip = 'Specifies the export mark.'; }
                field("Additional Statement"; Rec."Additional Statement") { ApplicationArea = All; ToolTip = 'Specifies any additional statement.'; }
            }

            part(ExportDocumentLines; "Export Document Lines")
            {
                ApplicationArea = All;
                Caption = 'Export Document Lines';
                SubPageLink = "Document No." = field("Document No.");
            }
        }
    }
}