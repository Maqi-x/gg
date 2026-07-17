{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program gg;
uses
    Raylib;
const
    W = 900;
    H = 900;

    OFF       = 180;
    THICKNESS = 22;
    GRAVITY   = 0.2;

    PLAYERSIZE = 70;

    ANIMSTEP = 3.0;
    ANIMMAX  = 90.0;

type
    TPlayer = record
        Rect: TRect;
        Pos:  TVec2;
        Vel:  TVec2;
    end;

var
    OuterRect:   TRect;
    InnerRect:   TRect;
    Player:      TPlayer;
    Cam:         TCamera2D;
    Angle:       Single;
    CurrGravity: TVec2;

    AnimProgress: Single;
    AnimDir:      Boolean; { false = left, true = right }

function DuringAnim: Boolean;
begin
    Result := AnimProgress < ANIMMAX;
end;

procedure UpdateCollision(var Player: TPlayer);
var
    LeftBound:   Single;
    RightBound:  Single;
    TopBound:    Single;
    BottomBound: Single;

    procedure Stuff(var Pos: Single; PosVal: Single; var Vel: Single);
    begin
        Pos := PosVal;
        Vel := 0;
    end;

begin
    LeftBound   := (W / 2) - (InnerRect.Width / 2);
    RightBound  := (W / 2) + (InnerRect.Width / 2);
    TopBound    := (H / 2) - (InnerRect.Height / 2);
    BottomBound := (H / 2) + (InnerRect.Height / 2);

    if Player.Pos.X < LeftBound then
        Stuff(Player.Pos.X, LeftBound, Player.Vel.X);
    if Player.Pos.X + PLAYERSIZE > RightBound then
        Stuff(Player.Pos.X, RightBound - PLAYERSIZE, Player.Vel.X);
    if Player.Pos.Y < TopBound then
        Stuff(Player.Pos.Y, TopBound, Player.Vel.Y);
    if Player.Pos.Y + PLAYERSIZE > BottomBound then
        Stuff(Player.Pos.Y, BottomBound - PLAYERSIZE, Player.Vel.Y);
end;

begin
    InitWindow(W, H, 'Gravity Game');
    SetConfigFlags(FLAG_MSAA_4X_HINT);
    SetConfigFlags(FLAG_WINDOW_HIGHDPI);
    SetTargetFPS(60);

    Cam.Target   := Vec(W / 2, H / 2);
    Cam.Offset   := Vec(W / 2, H / 2);
    Cam.Rotation := 0.0;
    Cam.Zoom     := 1.0;

    OuterRect := Rect(W / 2, H / 2, W - OFF*2, H - OFF*2);
    InnerRect := Rect(W / 2, H / 2, OuterRect.Width - THICKNESS*2, OuterRect.Height - THICKNESS*2);

    Player.Pos := Vec(W / 2 - PLAYERSIZE / 2, H / 2 - PLAYERSIZE / 2);
    Player.Vel := Vec(0, 0);

    AnimProgress := ANIMMAX;
    AnimDir      := false;

    while not WindowShouldClose do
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

        Angle := Cam.Rotation * DEG2RAD;
        CurrGravity := Vec(Sin(Angle) * GRAVITY, Cos(Angle) * GRAVITY);

        Player.Vel := Player.Vel + CurrGravity;
        Player.Pos := Player.Pos + Player.Vel;

        UpdateCollision(Player);

        Player.Rect := Rect(Player.Pos.X, Player.Pos.Y, PLAYERSIZE, PLAYERSIZE);

        BeginDrawing;
            ClearBackground(BLACK);
            BeginMode2D(Cam);
                DrawRectanglePro(OuterRect, Vec(OuterRect.Width/2, OuterRect.Height/2), 0, WHITE);
                DrawRectanglePro(InnerRect, Vec(InnerRect.Width/2, InnerRect.Height/2), 0, BLACK);
                DrawRectangleRec(Player.Rect, WHITE);
            EndMode2D;
        EndDrawing;
    end;
    CloseWindow;
end.
