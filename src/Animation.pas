{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
unit Animation;

interface
uses Raylib;

const
    ANIMSTEP = 3.75;
    ANIMMAX  = 90.0;

procedure InitAnim;
function DuringAnim: Boolean;
procedure UpdateAnim(var Cam: TCamera2D);

implementation
var
    AnimProgress: Single;
    AnimDir:      Boolean; { false = left, true = right }

procedure InitAnim;
begin
    AnimProgress := ANIMMAX;
    AnimDir      := false;
end;

function DuringAnim: Boolean;
begin
    Result := AnimProgress < ANIMMAX;
end;

procedure UpdateAnim(var Cam: TCamera2D);
begin
    if DuringAnim then
    begin
        AnimProgress := AnimProgress + ANIMSTEP;
        if AnimDir = false then
            Cam.Rotation := Cam.Rotation + ANIMSTEP
        else
            Cam.Rotation := Cam.Rotation - ANIMSTEP;
    end
    else
    begin
        if IsKeyDown(KEY_A) then
        begin
            AnimDir := false;
            AnimProgress := 0;
        end
        else if IsKeyDown(KEY_D) then
        begin
            AnimDir := true;
            AnimProgress := 0;
        end;
    end;
end;

end.
