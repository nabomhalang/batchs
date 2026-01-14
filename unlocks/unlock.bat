@echo off
setlocal enabledelayedexpansion


net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please run as Administrator.
    pause
    exit /b
)


set "targetFolder=C:\Program Files (x86)\Solusseum\MaestroWeb Agent"
set "renamedFolder=C:\Program Files (x86)\Solusseum\__MaestroWeb Agent"
set "targets=MaestroWebSvr.exe MaestroWebAgent.exe SoluSPSvr.exe lqndauccd.exe nfowjxyfd.exe qukapttp.exe"

:MENU
cls
echo ==================================================
echo         PROCESS CONTROL CENTER (GUI MODE)
echo ==================================================
echo.
echo   [1] ON  - Restore Folder ^& Start Processes (via start computer)
echo   [2] OFF - Kill Processes ^& Rename Folder
echo   [3] EXIT - Close
echo.
echo ==================================================
set /p choice="Select Option (1-3): "

if "%choice%"=="1" goto START_PROC
if "%choice%"=="2" goto KILL_PROC
if "%choice%"=="3" exit
goto MENU

:START_PROC
echo.
shutdown /r /t 0
echo Done.
pause
goto MENU

:KILL_PROC
echo.
echo [Action] Killing Processes via Blackout...
for %%i in (%targets%) do (
    for /f "tokens=2" %%A in ('tasklist /nh /fi "imagename eq %%i" 2^>nul ^| findstr /i "%%i"') do (
        set "pid=%%A"
        if not "!pid!"=="" (
            echo [Target] %%i (PID: !pid!)
            Blackout.exe -p !pid!
        )
    )
)

echo [Action] Renaming Folder to Disable Auto-restart...
if exist "%targetFolder%" (
    ren "%targetFolder%" "__MaestroWeb Agent"
    echo Folder renamed to __MaestroWeb Agent.
) else (
    echo Folder already renamed or not found.
)

echo Done.
pause
goto MENU