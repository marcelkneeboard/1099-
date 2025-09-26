tableextension 50422 "Sales Line Ext - AutoLot" extends "Sales Line"
{
    // Minimal stub so SO Action Handlers can call: SalesLine.AutoAssignLot();
    // Replace this body later with your real auto-allocation logic.
    procedure AutoAssignLot()
    begin
        // TODO: implement lot assignment here (create reservations / item tracking, etc.)
        // For now, this is a no-op so the action runs cleanly.
    end;
}