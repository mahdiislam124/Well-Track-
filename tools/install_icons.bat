@echo off
echo ========================================
echo    WellTrack Icon Installer
echo ========================================
echo.
echo This script will install the generated icons to your Flutter project
echo.

echo Checking if icons exist...
set missing_icons=0

echo Checking Android icons...
if not exist "assets\icons\android\mipmap-mdpi\ic_launcher.png" (
    echo ✗ Missing: assets\icons\android\mipmap-mdpi\ic_launcher.png
    set missing_icons=1
)
if not exist "assets\icons\android\mipmap-hdpi\ic_launcher.png" (
    echo ✗ Missing: assets\icons\android\mipmap-hdpi\ic_launcher.png
    set missing_icons=1
)
if not exist "assets\icons\android\mipmap-xhdpi\ic_launcher.png" (
    echo ✗ Missing: assets\icons\android\mipmap-xhdpi\ic_launcher.png
    set missing_icons=1
)
if not exist "assets\icons\android\mipmap-xxhdpi\ic_launcher.png" (
    echo ✗ Missing: assets\icons\android\mipmap-xxhdpi\ic_launcher.png
    set missing_icons=1
)
if not exist "assets\icons\android\mipmap-xxxhdpi\ic_launcher.png" (
    echo ✗ Missing: assets\icons\android\mipmap-xxxhdpi\ic_launcher.png
    set missing_icons=1
)

echo.
echo Checking iOS icons...
if not exist "assets\icons\ios\AppIcon.appiconset\Icon-App-1024x1024@1x.png" (
    echo ✗ Missing: assets\icons\ios\AppIcon.appiconset\Icon-App-1024x1024@1x.png
    set missing_icons=1
)

if %missing_icons%==1 (
    echo.
    echo ❌ Some icons are missing! Please generate all required icons first.
    echo Run tools\generate_icons.bat to generate the icons.
    echo.
    pause
    exit /b 1
)

echo ✓ All required icons found!
echo.

echo Installing Android icons...
echo Copying to android/app/src/main/res/mipmap-*/

if exist "android\app\src\main\res\mipmap-mdpi\ic_launcher.png" (
    copy "assets\icons\android\mipmap-mdpi\ic_launcher.png" "android\app\src\main\res\mipmap-mdpi\" >nul
    echo ✓ Installed mipmap-mdpi icon
) else (
    echo ✗ Could not install mipmap-mdpi icon
)

if exist "android\app\src\main\res\mipmap-hdpi\ic_launcher.png" (
    copy "assets\icons\android\mipmap-hdpi\ic_launcher.png" "android\app\src\main\res\mipmap-hdpi\" >nul
    echo ✓ Installed mipmap-hdpi icon
) else (
    echo ✗ Could not install mipmap-hdpi icon
)

if exist "android\app\src\main\res\mipmap-xhdpi\ic_launcher.png" (
    copy "assets\icons\android\mipmap-xhdpi\ic_launcher.png" "android\app\src\main\res\mipmap-xhdpi\" >nul
    echo ✓ Installed mipmap-xhdpi icon
) else (
    echo ✗ Could not install mipmap-xhdpi icon
)

if exist "android\app\src\main\res\mipmap-xxhdpi\ic_launcher.png" (
    copy "assets\icons\android\mipmap-xxhdpi\ic_launcher.png" "android\app\src\main\res\mipmap-xxhdpi\" >nul
    echo ✓ Installed mipmap-xxhdpi icon
) else (
    echo ✗ Could not install mipmap-xxhdpi icon
)

if exist "android\app\src\main\res\mipmap-xxxhdpi\ic_launcher.png" (
    copy "assets\icons\android\mipmap-xxxhdpi\ic_launcher.png" "android\app\src\main\res\mipmap-xxxhdpi\" >nul
    echo ✓ Installed mipmap-xxxhdpi icon
) else (
    echo ✗ Could not install mipmap-xxxhdpi icon
)

echo.
echo Installing iOS icons...
echo Copying to ios/Runner/Assets.xcassets/AppIcon.appiconset/

if exist "ios\Runner\Assets.xcassets\AppIcon.appiconset\" (
    xcopy "assets\icons\ios\AppIcon.appiconset\*" "ios\Runner\Assets.xcassets\AppIcon.appiconset\" /Y /E >nul
    echo ✓ Installed iOS icons
) else (
    echo ✗ Could not install iOS icons
)

echo.
echo ========================================
echo Icon installation completed!
echo ========================================
echo.
echo Next steps:
echo 1. Clean your Flutter project: flutter clean
echo 2. Get dependencies: flutter pub get
echo 3. Rebuild your app: flutter build apk (Android) or flutter build ios (iOS)
echo.
echo The new WellTrack icon should now appear on your device!
echo.
pause
