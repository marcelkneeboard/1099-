pageextension 50772 "Customer List Ext" extends "Customer List"  //22
{
    layout
    {
        // No layout changes.
        // All fields you listed already exist on the base page.
        // Add NEW custom fields here only if they exist on table 18 (Customer) or your tableextension.
        // Example (uncomment only if the field exists):
        // addafter(Name)
        // {
        //     field("Customer Code"; Rec."Customer Code") { }
        // }
    }

    actions
    {
        // No action changes.
        // The actions you listed already exist on the base page.
        // Add NEW custom actions here if you need them, e.g.:
        // addlast(Processing)
        // {
        //     action(MyCustomAction)
        //     {
        //         Caption = 'My Custom Action';
        //         Image = Action;
        //         ApplicationArea = All;
        //         trigger OnAction()
        //         begin
        //             Message('Hello from Customer List Ext');
        //         end;
        //     }
        // }
    }
}