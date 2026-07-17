{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
unit Utils;

interface
uses
    Raylib;

function Color(R, G, B: Byte): TColor;

implementation

function Color(R, G, B: Byte): TColor;
begin
    Result.R := R;
    Result.G := G;
    Result.B := B;
    Result.A := 255;
end;

end.
