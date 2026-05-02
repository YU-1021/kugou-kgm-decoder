@echo off
chcp 65001 >nul

echo ========================================
echo    Kugou KGM Decoder Batch Script
echo ========================================
echo.

set "SCRIPT_DIR=%~dp0"
set "ORIGIN=%SCRIPT_DIR%oriain"
set "OUTPUT=%SCRIPT_DIR%output"
set "DECODER=%SCRIPT_DIR%kgm-decoder-windows-amd64_2.exe"

if not exist "%DECODER%" (
    echo [ERROR] Decoder not found: %DECODER%
    pause
    exit /b 1
)

if not exist "%ORIGIN%" (
    echo [ERROR] oriain directory not found: %ORIGIN%
    pause
    exit /b 1
)

if not exist "%OUTPUT%" (
    echo [INFO] Creating output directory: %OUTPUT%
    mkdir "%OUTPUT%"
)

echo [INFO] Input directory:  %ORIGIN%
echo [INFO] Output directory: %OUTPUT%
echo.
echo [INFO] Copying files from oriain to output...
xcopy "%ORIGIN%\*.*" "%OUTPUT%\" /E /I /Y >nul

echo [INFO] Starting decoding...
echo.

"%DECODER%" -r "%OUTPUT%"

if %errorlevel% equ 0 (
    echo.
    echo [SUCCESS] Decoding completed!
    echo [INFO] Renaming output files...
    powershell -Command "Get-ChildItem -Path '%OUTPUT%' -Recurse -File | Where-Object { $_.Name -match '\.kgm\.' } | ForEach-Object { $newName = $_.Name -replace '\.kgm', ''; Rename-Item $_.FullName -NewName $newName }"
) else (
    echo.
    echo [ERROR] Decoding failed with exit code: %errorlevel%
)

echo [INFO] Output files are in: %OUTPUT%
echo.
pause
