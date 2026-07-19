{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program gg;
uses
    Raylib,
    Utils,
    Animation,
    Levels,
    FirstLevel,
    SecondLevel,
    EndLevel;

const
    W = 900;
    H = 900;

    OFF       = 180;
    THICKNESS = 22;
    GRAVITY   = 0.3;

    PLAYERSIZE = 35;

type
    TPlayer = record
        Rect:    TRect;
        Pos:     TVec2;
        Vel:     TVec2;
        PrevPos: TVec2;
    end;

    TGravityGame = class
    private
        OuterRect:   TRect;
        InnerRect:   TRect;
        TopLeft:     TVec2;
        CellSize:    TVec2;
        Player:      TPlayer;
        Cam:         TCamera2D;

        CurrLevel:    TLevel;
        CurrLevelIdx: Integer;
        Levels:       Array of TLevel;

        procedure UpdateCollision;
        procedure LoadNextLevel;

        procedure Render;

    public
        constructor Create;
        procedure RunLoop;
    end;

procedure TGravityGame.UpdateCollision;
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

    Player.Rect := Rect(Player.Pos.X, Player.Pos.Y, PLAYERSIZE, PLAYERSIZE);

    case CheckLevelCollision(CurrLevel, TopLeft, Player.Rect, CellSize) of
        1: begin
            Player.Pos := Player.PrevPos;
            Player.Vel := Vec(0, 0);
            Player.Rect := Rect(Player.Pos.X, Player.Pos.Y, PLAYERSIZE, PLAYERSIZE);
        end;
        2: LoadNextLevel;
    end;
end;

constructor TGravityGame.Create;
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

    TopLeft := Vec(InnerRect.X - (InnerRect.Width / 2), InnerRect.Y - (InnerRect.Height / 2));
    CellSize := Vec(InnerRect.Height / GRIDSIZE, InnerRect.Width / GRIDSIZE);

    SetLength(Levels, 3);
    Levels[0] := FIRST_LEVEL;
    Levels[1] := SECOND_LEVEL;
    Levels[2] := END_LEVEL;

    { ugly but works }
    CurrLevelIdx := -1;
    LoadNextLevel;

    InitAnim;
end;

procedure TGravityGame.LoadNextLevel;
begin
    if CurrLevelIdx = High(Levels) then
        Exit; { should be unreachable, but just to be sure }

    CurrLevelIdx := CurrLevelIdx + 1;
    CurrLevel := Levels[CurrLevelIdx];
    Player.Pos := TopLeft;
    Player.Vel := Vec(0, 0);
    Cam.Rotation := 0;
end;

procedure TGravityGame.Render;
begin
    ClearBackground(BLACK);
    BeginMode2D(Cam);
        DrawRectanglePro(OuterRect, Vec(OuterRect.Width/2, OuterRect.Height/2), 0, WHITE);
        DrawRectanglePro(InnerRect, Vec(InnerRect.Width/2, InnerRect.Height/2), 0, BLACK);

        RenderLevel(CurrLevel, TopLeft, CellSize);

        DrawRectangleRec(Player.Rect, Color(52, 235, 235));
    EndMode2D;
end;

procedure TGravityGame.RunLoop;
var
    CurrGravity: TVec2;
    Angle:       Single;
begin
    while not WindowShouldClose do
    begin
        UpdateAnim(Cam);

        Angle := Cam.Rotation * DEG2RAD;
        CurrGravity := Vec(Sin(Angle) * GRAVITY, Cos(Angle) * GRAVITY);

        Player.PrevPos := Player.Pos;
        Player.Vel := Player.Vel + CurrGravity;
        Player.Pos := Player.Pos + Player.Vel;

        Player.Rect := Rect(Player.Pos.X, Player.Pos.Y, PLAYERSIZE, PLAYERSIZE);

        UpdateCollision;

        BeginDrawing;
            Render;
        EndDrawing;
    end;
    CloseWindow;
end;

var
    game: TGravityGame;
begin
    game := TGravityGame.Create();
    game.RunLoop();
end.
