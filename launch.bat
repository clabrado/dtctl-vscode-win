@echo off
setlocal

set SCRIPT_DIR=%~dp0
set SCRIPT_DIR=%SCRIPT_DIR:~0,-1%

set CODE_EXE=

rem User install (no admin required) — most common on managed machines
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" (
    set CODE_EXE="%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd"
    goto :launch
)

rem System install
if exist "C:\Program Files\Microsoft VS Code\bin\code.cmd" (
    set CODE_EXE="C:\Program Files\Microsoft VS Code\bin\code.cmd"
    goto :launch
)

rem Insiders build
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code Insiders\bin\code-insiders.cmd" (
    set CODE_EXE="%LOCALAPPDATA%\Programs\Microsoft VS Code Insiders\bin\code-insiders.cmd"
    goto :launch
)

rem Last resort — hope it's on PATH
where code >nul 2>&1
if %errorlevel% == 0 (
    set CODE_EXE=code
    goto :launch
)

echo VS Code was not found on this machine.
echo Please install VS Code from https://code.visualstudio.com and try again.
pause
exit /b 1

:launch
echo Starting dtctl extension in VS Code...
%CODE_EXE% --extensionDevelopmentPath="%SCRIPT_DIR%"
