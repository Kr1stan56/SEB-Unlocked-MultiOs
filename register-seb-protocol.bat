@echo off
setlocal enabledelayedexpansion

:: Find SafeExamBrowser.exe relative to this script
set "SCRIPT_DIR=%~dp0"
set "SEB_EXE="

:: Check common locations
if exist "%SCRIPT_DIR%SafeExamBrowser.exe" (
    set "SEB_EXE=%SCRIPT_DIR%SafeExamBrowser.exe"
) else if exist "%SCRIPT_DIR%SafeExamBrowser.Runtime\bin\x64\Debug\SafeExamBrowser.exe" (
    set "SEB_EXE=%SCRIPT_DIR%SafeExamBrowser.Runtime\bin\x64\Debug\SafeExamBrowser.exe"
) else if exist "%SCRIPT_DIR%SafeExamBrowser.Runtime\bin\x64\Release\SafeExamBrowser.exe" (
    set "SEB_EXE=%SCRIPT_DIR%SafeExamBrowser.Runtime\bin\x64\Release\SafeExamBrowser.exe"
) else (
    :: Search recursively
    for /r "%SCRIPT_DIR%" %%f in (SafeExamBrowser.exe) do (
        if not defined SEB_EXE (
            echo %%f | findstr /i "UnitTests obj" >nul
            if errorlevel 1 set "SEB_EXE=%%f"
        )
    )
)

if not defined SEB_EXE (
    echo ERROR: SafeExamBrowser.exe not found!
    echo Make sure this script is in the SEB folder or build the project first.
    pause
    exit /b 1
)

echo Found SEB at: %SEB_EXE%
echo.
echo Registering seb:// and sebs:// protocol handlers...
echo Registering .seb file association...
echo.

:: Register seb:// protocol
reg add "HKCU\Software\Classes\seb" /ve /d "URL:Safe Exam Browser Protocol" /f >nul
reg add "HKCU\Software\Classes\seb" /v "URL Protocol" /d "" /f >nul
reg add "HKCU\Software\Classes\seb\shell\open\command" /ve /d "\"%SEB_EXE%\" \"%%1\"" /f >nul

:: Register sebs:// protocol
reg add "HKCU\Software\Classes\sebs" /ve /d "URL:Safe Exam Browser Secure Protocol" /f >nul
reg add "HKCU\Software\Classes\sebs" /v "URL Protocol" /d "" /f >nul
reg add "HKCU\Software\Classes\sebs\shell\open\command" /ve /d "\"%SEB_EXE%\" \"%%1\"" /f >nul

:: Register .seb file association
reg add "HKCU\Software\Classes\.seb" /ve /d "SafeExamBrowser.Config" /f >nul
reg add "HKCU\Software\Classes\SafeExamBrowser.Config" /ve /d "Safe Exam Browser Configuration" /f >nul
reg add "HKCU\Software\Classes\SafeExamBrowser.Config\shell\open\command" /ve /d "\"%SEB_EXE%\" \"%%1\"" /f >nul

echo Done! SEB protocol handlers registered:
echo   - seb:// links will open in SEB Browser
echo   - sebs:// links will open in SEB Browser
echo   - .seb files will open in SEB Browser
echo.
echo SEB path: %SEB_EXE%
echo.
pause
