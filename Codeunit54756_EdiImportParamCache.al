codeunit 54756 "EDI Import Param Cache"
{
    SingleInstance = true;

    var
        ExpectedPONo: Code[20];

    procedure SetExpectedPO(PONo: Code[20])
    begin
        ExpectedPONo := PONo;
    end;

    procedure GetExpectedPO(): Code[20]
    begin
        exit(ExpectedPONo);
    end;

    procedure ResetParams()
    begin
        // don't shadow global Clear(); just reset our vars here
        ExpectedPONo := '';
    end;
}