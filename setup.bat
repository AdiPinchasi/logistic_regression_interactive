@echo off
title Logistic Regression - Setup
color 0A

echo.
echo  ================================================
echo   Logistic Regression Notebook - Windows Setup
echo  ================================================
echo.

REM ── Check Python is installed ──────────────────────────────────────
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found!
    echo  Please install Python from https://www.python.org/downloads/
    echo  Make sure to check "Add Python to PATH" during install.
    pause
    exit /b 1
)

echo  [1/4] Python found:
python --version
echo.

REM ── Create virtual environment ─────────────────────────────────────
echo  [2/4] Creating virtual environment...
python -m venv logistic_env
if errorlevel 1 (
    echo  [ERROR] Failed to create virtual environment.
    pause
    exit /b 1
)
echo  Done!
echo.

REM ── Upgrade pip ────────────────────────────────────────────────────
echo  [3/4] Upgrading pip...
logistic_env\Scripts\python.exe -m pip install --upgrade pip -q
echo  Done!
echo.

REM ── Install requirements ───────────────────────────────────────────
echo  [4/4] Installing packages (this may take a few minutes)...
logistic_env\Scripts\pip.exe install -r requirements.txt
if errorlevel 1 (
    echo  [ERROR] Package installation failed.
    pause
    exit /b 1
)

echo.
echo  ================================================
echo   Setup complete! Launching Jupyter notebook...
echo  ================================================
echo.

logistic_env\Scripts\jupyter.exe notebook logistic_regression_explained.ipynb

pause
