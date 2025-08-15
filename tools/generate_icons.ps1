# WellTrack Icon Generator PowerShell Script
# This script helps generate app icons for the WellTrack app

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    WellTrack Icon Generator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "This script will help you generate app icons for WellTrack" -ForegroundColor Yellow
Write-Host ""

Write-Host "Prerequisites:" -ForegroundColor Yellow
Write-Host "1. You need the SVG icon file: assets/icons/welltrack_icon.svg" -ForegroundColor White
Write-Host "2. Internet connection to use online icon generators" -ForegroundColor White
Write-Host ""

# Check if SVG file exists
$svgPath = "assets\icons\welltrack_icon.svg"
if (Test-Path $svgPath) {
    Write-Host "✓ SVG file found at: $svgPath" -ForegroundColor Green
    
    # Open SVG file
    Write-Host "Opening SVG file..." -ForegroundColor Yellow
    Start-Process $svgPath
} else {
    Write-Host "✗ SVG file not found at: $svgPath" -ForegroundColor Red
    Write-Host "Please ensure the SVG file exists before running this script." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Opening online icon generators..." -ForegroundColor Yellow

# Open online icon generators
$urls = @(
    "https://appicon.co/",
    "https://makeappicon.com/",
    "https://icon.kitchen/"
)

foreach ($url in $urls) {
    Write-Host "Opening: $url" -ForegroundColor Blue
    Start-Process $url
    Start-Sleep -Seconds 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Instructions:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "1. Use one of the online tools above to generate icons" -ForegroundColor White
Write-Host "2. Upload the SVG file: assets/icons/welltrack_icon.svg" -ForegroundColor White
Write-Host "3. Download the generated icon pack" -ForegroundColor White
Write-Host "4. Extract and place icons in the correct folders:" -ForegroundColor White
Write-Host ""

Write-Host "Android icons go to:" -ForegroundColor Yellow
Write-Host "  assets/icons/android/mipmap-*/" -ForegroundColor White
Write-Host ""

Write-Host "iOS icons go to:" -ForegroundColor Yellow
Write-Host "  assets/icons/ios/AppIcon.appiconset/" -ForegroundColor White
Write-Host ""

Write-Host "5. After placing icons, run the installation script" -ForegroundColor White
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Ask if user wants to install icons now
$choice = Read-Host "Would you like to install the icons now? (Y/N)"

if ($choice -eq "Y" -or $choice -eq "y") {
    Write-Host ""
    Write-Host "Installing icons..." -ForegroundColor Yellow
    
    # Check if install script exists
    $installScript = "tools\install_icons.bat"
    if (Test-Path $installScript) {
        & $installScript
    } else {
        Write-Host "Installation script not found. Please run it manually." -ForegroundColor Red
    }
} else {
    Write-Host ""
    Write-Host "Icons not installed. You can run tools\install_icons.bat later." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Icon generation process completed!" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to exit"
