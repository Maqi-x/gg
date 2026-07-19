{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
unit Levels;

interface
uses
    Raylib;

const
    GRIDSIZE = 12;
type
    { we absolutely need 64 bits per element guys }
    TCell  = UInt64;
    TLevel = Array[0..GRIDSIZE-1] of Array[0..GRIDSIZE-1] of TCell;

procedure RenderLevel(Level: TLevel; Position: TVec2; CellSize: TVec2);
function CheckLevelCollision(Level: TLevel; Position: TVec2; Shape: TRect; CellSize: TVec2): TCell;

implementation

procedure RenderLevel(Level: TLevel; Position: TVec2; CellSize: TVec2);
var
    Y, X: Integer;
begin
    for Y := 0 to GRIDSIZE - 1 do
        for X := 0 to GRIDSIZE - 1 do
        begin
            case Level[X][Y] of
                { 0: explicitly ignored }
                1: DrawRectangleV(Position + Vec(X * CellSize.X, Y * CellSize.Y), CellSize, WHITE);
                2: DrawRectangleV(Position + Vec(X * CellSize.X, Y * CellSize.Y), CellSize, VIOLET);
                3: DrawRectangleV(Position + Vec(X * CellSize.X, Y * CellSize.Y), CellSize, GRAY);
            end;
        end;
end;

function CheckLevelCollision(Level: TLevel; Position: TVec2; Shape: TRect; CellSize: TVec2): TCell;
var
    Y, X: Integer;
    BlockRect: TRect;
begin
    for Y := 0 to GRIDSIZE - 1 do
    begin
        for X := 0 to GRIDSIZE - 1 do
        begin
            if Level[X][Y] = 0 then continue;

            BlockRect := Rect(
                Position.X + X * CellSize.X,
                Position.Y + Y * CellSize.Y,
                CellSize.X, CellSize.Y
            );

            if CheckCollisionRecs(Shape, BlockRect) then Exit(Level[X][Y]);
        end;
    end;

    Result := 0;
end;

end.
