{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
{$ifdef MSWINDOWS} {$apptype CONSOLE} {$endif}

program gg;
uses
    Raylib;

const
    W = 800;
    H = 450;
begin
    InitWindow(W, H, 'This is a Raylib window');
    SetTargetFPS(60);

    while not WindowShouldClose do
    begin
        ClearBackground(WHITE);
        BeginDrawing;
            DrawText('Hello World!', 20, 20, 20, MAROON);
            DrawText(TextFormat('FPS is %d', GetFPS), 20, 50, 20, MAROON);
            DrawTriangle(Vec(W div 2, 150), Vec(W div 2 - 80, 300), Vec(W div 2 + 80, 300), DARKBLUE);
        EndDrawing;
    end;
    CloseWindow;
end.
