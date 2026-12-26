@echo off
title Disable UAC (EnableLUA = 0)

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please run this file as Administrator.
    pause
    exit /b 1
)

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA /t REG_DWORD /d 0 /f
echo.
echo [OK] Done! EnableLUA set to 0.
echo Please restart your PC to apply changes.
pause