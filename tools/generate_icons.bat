@echo off
echo ========================================
echo    WellTrack Icon Generator
echo ========================================
echo.
echo This script will help you generate app icons for WellTrack
echo.
echo Prerequisites:
echo 1. You need the SVG icon file: assets/icons/welltrack_icon.svg
echo 2. Internet connection to use online icon generators
echo.
echo.

echo Step 1: Opening the SVG icon file...
if exist "assets\icons\welltrack_icon.svg" (
    start "" "assets\icons\welltrack_icon.svg"
    echo ✓ SVG file opened
) else (
    echo ✗ SVG file not found at assets\icons\welltrack_icon.svg
    pause
    exit /b 1
)

echo.
echo Step 2: Opening online icon generators...
echo Opening App Icon Generator...
start "" "https://appicon.co/"
echo Opening MakeAppIcon...
start "" "https://makeappicon.com/"
echo Opening Icon Kitchen...
start "" "https://icon.kitchen/"

echo.
echo ========================================
echo Instructions:
echo ========================================
echo.
echo 1. Use one of the online tools above to generate icons
echo 2. Upload the SVG file: assets/icons/welltrack_icon.svg
echo 3. Download the generated icon pack
echo 4. Extract and place icons in the correct folders:
echo.
echo Android icons go to:
echo   assets/icons/android/mipmap-*/
echo.
echo iOS icons go to:
echo   assets/icons/ios/AppIcon.appiconset/
echo.
echo 5. After placing icons, run the installation script
echo.
echo ========================================
echo.
pause

echo.
echo Step 3: Installing icons...
echo.
echo Would you like to install the icons now? (Y/N)
set /p choice="Enter your choice: "

if /i "%choice%"=="Y" (
    echo.
    echo Installing icons...
    call tools\install_icons.bat
) else (
    echo.
    echo Icons not installed. You can run tools\install_icons.bat later.
)

echo.
echo Icon generation process completed!
echo.
pause
