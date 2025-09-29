@if (@CodeSection == @Batch) @then


@echo off

rem Use %SendKeys% to send keys to the keyboard buffer
set SendKeys=CScript //nologo //E:JScript "%~F0"

rem Inicia o Firefox
start firefox https://www.tiktok.com/messages/
timeout /t 12

rem Chega na conversa com o Daniel
for /L %%a in (1,1,3) do (
    %SendKeys% "{TAB}"
)

%SendKeys% "{ENTER}" 
%SendKeys% "{TAB}" 
%SendKeys% "{ENTER}" 

timeout /t 2
rem Chega na caixa de digitação
%SendKeys% "^l"
timeout /t 1 >nul
for /L %%a in (1,1,8) do (
    %SendKeys% "+{TAB}"
)

rem Escreve finalmente
%SendKeys% ".{ENTER}"

rem Garante que a janela do Firefox está em foco
%SendKeys% "ACTIVATE::Mozilla Firefox"
timeout /t 1 >nul

rem Fecha o programa
%SendKeys% "{TAB}"
%SendKeys% "^w"
goto :EOF

@end
// JScript section

var WshShell = WScript.CreateObject("WScript.Shell");
var arg = WScript.Arguments(0);

// Se o argumento começar com 'ACTIVATE::', ativamos a janela
if (arg.substring(0, 10).toUpperCase() === "ACTIVATE::") {
    var windowTitle = arg.substring(10);
    WshShell.AppActivate(windowTitle);
} else {
    // Caso contrário, funciona como antes, enviando as teclas
    WshShell.SendKeys(arg);
}