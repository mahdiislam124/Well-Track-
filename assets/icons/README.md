# WellTrack App Icons

This directory contains the app icons for the WellTrack health tracking application.

## Icon Design

The WellTrack app icon features:
- **Heart Symbol**: Represents health, care, and wellness
- **Pulse Line**: Symbolizes health monitoring and tracking
- **Wellness Leaf**: Represents nature, growth, and holistic health
- **Gradient Background**: Modern gradient from health green to medical blue to wellness purple
- **Rounded Corners**: Contemporary, friendly design aesthetic

## Directory Structure

```
assets/icons/
├── welltrack_icon.svg          # Source SVG icon (1024x1024)
├── android/                    # Android mipmap icons
│   ├── mipmap-mdpi/           # 48x48 px
│   ├── mipmap-hdpi/           # 72x72 px
│   ├── mipmap-xhdpi/          # 96x96 px
│   ├── mipmap-xxhdpi/         # 144x144 px
│   └── mipmap-xxxhdpi/        # 192x192 px
├── ios/                        # iOS AppIcon assets
│   └── AppIcon.appiconset/     # iOS icon set
└── README.md                   # This file
```

## Required Icon Sizes

### Android (mipmap)
- **mdpi**: 48x48 px
- **hdpi**: 72x72 px
- **xhdpi**: 96x96 px
- **xxhdpi**: 144x144 px
- **xxxhdpi**: 192x192 px

### iOS (AppIcon.appiconset)
- **20x20@1x**: 20x20 px
- **20x20@2x**: 40x40 px
- **20x20@3x**: 60x60 px
- **29x29@1x**: 29x29 px
- **29x29@2x**: 58x58 px
- **29x29@3x**: 87x87 px
- **40x40@1x**: 40x40 px
- **40x40@2x**: 80x80 px
- **40x40@3x**: 120x120 px
- **60x60@2x**: 120x120 px
- **60x60@3x**: 180x180 px
- **76x76@1x**: 76x76 px
- **76x76@2x**: 152x152 px
- **83.5x83.5@2x**: 167x167 px
- **1024x1024@1x**: 1024x1024 px

## How to Generate Icons

### Option 1: Using Inkscape (Recommended)
1. Install Inkscape from https://inkscape.org/release/
2. Run the Python script: `python tools/convert_icons.py`
3. The script will generate all required sizes automatically

### Option 2: Online Icon Generators
Use these online tools to generate all sizes from the SVG:
- [App Icon Generator](https://appicon.co/)
- [MakeAppIcon](https://makeappicon.com/)
- [Icon Kitchen](https://icon.kitchen/)

### Option 3: Manual Generation
1. Open the SVG in any vector graphics editor
2. Export to PNG at each required size
3. Place files in the appropriate directories

## Installation

### Android
1. Copy the generated PNG files to `android/app/src/main/res/mipmap-*/`
2. Replace existing `ic_launcher.png` files
3. Clean and rebuild the project

### iOS
1. Copy the generated PNG files to `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
2. Replace existing icon files
3. Clean and rebuild the project

## Color Scheme

The icon uses these colors:
- **Health Green**: #4CAF50
- **Medical Blue**: #2196F3
- **Wellness Purple**: #9C27B0

## Notes

- All icons must be square (1:1 aspect ratio)
- PNG format is recommended for best quality
- Icons should have no transparency issues
- Test on actual devices to ensure proper display
- The SVG source can be modified to adjust colors, shapes, or layout

## Troubleshooting

If icons don't display correctly:
1. Ensure all required sizes are present
2. Check file permissions and naming
3. Clean and rebuild the project
4. Verify icon files are not corrupted
5. Check platform-specific requirements
