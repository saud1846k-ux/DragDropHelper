@echo off
title Restore UAC (EnableLUA = 1)

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please run this file as Administrator.
    pause
    exit /b 1
)

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA /t REG_DWORD /d 1 /f
echo.
echo [OK] Done! EnableLUA restored to 1.
echo Please restart your PC to apply changes.
pause