enum 50102 "NAVT Count Status"
{
    Extensible = true;

    value(0; Open)
    {
        Caption = 'Open';
    }
    value(1; "In Progress")
    {
        Caption = 'In Progress';
    }
    value(2; "Pending Approval")
    {
        Caption = 'Pending Approval';
    }
    value(3; "Ready to Adjust")
    {
        Caption = 'Ready to Adjust';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Error)
    {
        Caption = 'Error';
    }
}