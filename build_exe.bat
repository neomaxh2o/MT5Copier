@echo off
setlocal enabledelayedexpansion

REM =========================================================
REM Build EXE - Intradia MT5 Copier SLAVE
REM =========================================================

REM 1) Activate venv (recommended)
if exist .venv\Scripts\activate.bat (
  call .venv\Scripts\activate.bat
) else (
  echo [WARN] No .venv found. Using system Python.
)

REM 2) Ensure PyInstaller
python -c "import PyInstaller" 2>nul || (
  echo [INFO] Installing PyInstaller...
  pip install pyinstaller
)

REM 3) Clean previous builds
rmdir /s /q build 2>nul
rmdir /s /q dist 2>nul

REM 4) Build
REM --windowed: no console (Tk app)
REM --add-data : bundle default templates (used for first-run auto-creation)
REM --hidden-import: safety for MetaTrader5 and cryptography ed25519

pyinstaller ^
  --noconfirm --clean --onefile --windowed ^
  --name "mt5_slave" ^
  --add-data "data\settings.json;data" ^
  --add-data "data\mapping.json;data" ^
  --hidden-import MetaTrader5 ^
  --hidden-import cryptography.hazmat.primitives.asymmetric.ed25519 ^
  apps\app_slave_tk.py

echo.
echo Build OK. Output:
echo   dist\mt5_slave.exe
echo.
pause
