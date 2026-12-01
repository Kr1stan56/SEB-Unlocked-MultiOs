@echo off
echo Removing SEB protocol handlers...
echo.

reg delete "HKCU\Software\Classes\seb" /f >nul 2>nul
reg delete "HKCU\Software\Classes\sebs" /f >nul 2>nul
reg delete "HKCU\Software\Classes\.seb" /f >nul 2>nul
reg delete "HKCU\Software\Classes\SafeExamBrowser.Config" /f >nul 2>nul

echo Done! SEB protocol handlers removed.
echo   - seb:// links will no longer open in SEB Browser
echo   - sebs:// links will no longer open in SEB Browser
echo   - .seb files will no longer open in SEB Browser
echo.
echo If the original SEB is installed, its handlers will take over again.
echo.
pause
