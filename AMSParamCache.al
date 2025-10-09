codeunit 50971 "AMS Cert Param Cache"
{
    SingleInstance = true;

    var
        Plant1: Code[20];
        Plant2: Code[20];
        Plant3: Code[20];
        IncludeLunchitas: Boolean;

    procedure SetParams(p1: Code[20]; p2: Code[20]; p3: Code[20]; includeLunch: Boolean)
    begin
        Plant1 := p1;
        Plant2 := p2;
        Plant3 := p3;
        IncludeLunchitas := includeLunch;
    end;

    procedure GetPlants(var p1: Code[20]; var p2: Code[20]; var p3: Code[20]; var includeLunch: Boolean)
    begin
        p1 := Plant1;
        p2 := Plant2;
        p3 := Plant3;
        includeLunch := IncludeLunchitas;
    end;
}