@echo off
setlocal

REM One-click launcher for the auto montage pipeline.
cd /d "%~dp0"

echo ============================================
echo   Auto Montage Pipeline
echo ============================================

python --version >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Python is not available in PATH.
  echo Install Python 3.10+ and try again.
  pause
  exit /b 1
)

ffmpeg -version >nul 2>&1
if errorlevel 1 (
  echo [ERROR] ffmpeg is not available in PATH.
  echo Install ffmpeg and try again.
  pause
  exit /b 1
)

if "%~1"=="" (
  echo [INFO] Running default manifest: public/automation/manifest_template_10min.csv
  python automation/auto_insert.py
) else (
  echo [INFO] Running custom manifest: %~1
  python automation/auto_insert.py "%~1"
)

if errorlevel 1 (
  echo [ERROR] Pipeline failed.
  pause
  exit /b 1
)

echo [OK] Done. Final file: output\rough_cut.mp4
echo [INFO] Lines like "Filtered source" are quality checks, not fatal errors.
pause
exit /b 0
