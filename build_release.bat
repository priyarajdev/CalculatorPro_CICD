@echo off
setlocal

cd /d "%~dp0"

if exist build rmdir /s /q build

cmake -S . -B build -G "Visual Studio 18 2026"
if errorlevel 1 goto error

cmake --build build --config Release
if errorlevel 1 goto error

if exist "build\Release\app.exe" (
    "build\Release\app.exe"
) else (
    echo Could not find build\Release\app.exe
)

pause
exit /b 0

:error
echo Release build failed.
pause
exit /b 1