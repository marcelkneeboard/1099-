page 50037 "Region Card"
{
    PageType = Card;
    SourceTable = "Region";
    Caption = 'Region Card';
    ApplicationArea = All;
    UsageCategory = None; // shown via List
    Editable = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

// ---------- LIST PAGE ----------
