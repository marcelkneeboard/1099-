codeunit 50014 "Execute Codeunit"
{
    trigger OnRun()
    var
        z: BigInteger;
    begin
        // CODEUNIT.RUN(CODEUNIT::"Test"); // Example of running another codeunit, if needed
        z := Multiply(5, 2);
        Message(Format(z));
    end;

    local procedure Multiply(X: BigInteger; Y: BigInteger): BigInteger
    begin
        exit(X * Y);
    end;
}