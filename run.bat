@echo off
rem Windows-Script launcher: runs Windows-Script.ps1 and keeps the window open.

rem -Help and -Version do not need admin rights, so run them directly.
if not "%~1"=="" goto run

rem The security checks need admin rights. If this window is not elevated,
rem show the UAC prompt and start this file again as administrator.
net session >nul 2>&1
if not errorlevel 1 goto run
echo Asking for administrator rights...
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
if errorlevel 1 (
    echo Administrator rights were not given, so the security checks cannot run.
    pause
)
exit /b

:run
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Windows-Script.ps1" %*
echo.
if errorlevel 1 (
    echo The script stopped because of an error. See the [ERROR] message above.
) else (
    echo The script has finished. The results are shown above.
)
pause
