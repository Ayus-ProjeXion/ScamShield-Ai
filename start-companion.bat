@echo off
title ∀VITR AI — Windows Desktop Shield Companion
echo ========================================================
echo   ∀VITR AI — Windows Real-Time Scam Shield Companion
echo ========================================================
echo.

set "PY_CMD="

python -c "import sys" >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    set "PY_CMD=python"
    goto launch
)

py -c "import sys" >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    set "PY_CMD=py"
    goto launch
)

echo [ERROR] A working Python installation was not found in your system PATH.
echo Please install Python 3.8+ from https://www.python.org/
echo (Check the box "Add Python to PATH" during installation).
echo.
pause
exit /b 1

:launch
%PY_CMD% desktop_companion.py
pause
