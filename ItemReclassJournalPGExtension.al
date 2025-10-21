pageextension 50199 "Item Reclass. Journal Ext" extends "Item Reclass. Journal" //393
{
    layout
    {
        // You listed: CurrentJnlBatchName -> caption 'Batch Name'
        modify(CurrentJnlBatchName)
        {
            Caption = 'Batch Name';
        }

        // Add your custom columns in the right places.
        addafter("Bin Code")
        {
            field("Old Container License Plate"; Rec."Old Container License Plate")
            {
                ApplicationArea = All;
                Caption = 'Container License Plate';
            }
        }

        addafter("New Bin Code")
        {
            field("New Container License Plate"; Rec."New Container License Plate")
            {
                ApplicationArea = All;
            }
        }

        addafter("New Bin Code")
        {
            field("New Lot Status Code"; Rec."New Lot Status Code")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        // Put your custom actions here; don't duplicate base ones.
        addlast(Processing)
        {
            action(MoveContainer)
            {
                ApplicationArea = All;
                Caption = 'Move Container';
                Image = TransferOrder;
                trigger OnAction()
                begin
                    // TODO: your logic
                end;
            }

            action(NewContainer)
            {
                ApplicationArea = All;
                Caption = 'New Container';
                Image = New;
                trigger OnAction()
                begin
                    // TODO: your logic
                end;
            }
        }
    }
}