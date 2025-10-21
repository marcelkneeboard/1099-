page 50874 "Off Invoice Allowance Lines" //50031
{
    PageType = List;
    SourceTable = "Off Invoice Allowance Line";
    ApplicationArea = All;
    Caption = 'Off Invoice Allowance Lines';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Allowance Code"; Rec."Allowance Code") { ApplicationArea = All; }
                field("Document Type"; Rec."Document Type") { ApplicationArea = All; }
                field("Sales Type"; Rec."Sales Type") { ApplicationArea = All; }
                field("Sales Code"; Rec."Sales Code") { ApplicationArea = All; }
                field(Basis; Rec.Basis) { ApplicationArea = All; }
                field(Method; Rec.Method) { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field("Starting Date"; Rec."Starting Date") { ApplicationArea = All; }
                field("Ending Date"; Rec."Ending Date") { ApplicationArea = All; }
                field("Minimum Quantity"; Rec."Minimum Quantity") { ApplicationArea = All; }
                field("Tax Excludes Allowance"; Rec."Tax Excludes Allowance") { ApplicationArea = All; }
                field("G/L Account"; Rec."G/L Account") { ApplicationArea = All; }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { ApplicationArea = All; }
                field(Allowance; Rec.Allowance) { ApplicationArea = All; }
                // Uncomment if you want to expose the filter field
                // field("Brand Filter"; Rec."Brand Filter") { ApplicationArea = All; }
            }
        }
    }
}