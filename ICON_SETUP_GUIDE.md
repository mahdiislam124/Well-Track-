# WellTrack App Icon Setup Guide

This guide will walk you through replacing the current app icon with the new health-focused WellTrack icon.

## 🎨 What We've Created

I've created a complete icon system for your WellTrack app featuring:

- **Heart Symbol**: Represents health, care, and wellness
- **Pulse Line**: Symbolizes health monitoring and tracking  
- **Wellness Leaf**: Represents nature, growth, and holistic health
- **Modern Gradient**: Health green → Medical blue → Wellness purple
- **Rounded Design**: Contemporary, friendly aesthetic

## 📁 Project Structure Created

```
welltrack1/
├── assets/
│   └── icons/
│       ├── welltrack_icon.svg          # Source icon (1024x1024)
│       ├── android/                    # Android mipmap icons
│       │   ├── mipmap-mdpi/           # 48x48 px
│       │   ├── mipmap-hdpi/           # 72x72 px
│       │   ├── mipmap-xhdpi/          # 96x96 px
│       │   ├── mipmap-xxhdpi/         # 144x144 px
│       │   └── mipmap-xxxhdpi/        # 192x192 px
│       ├── ios/                        # iOS AppIcon assets
│       │   └── AppIcon.appiconset/     # iOS icon set
│       └── README.md                   # Detailed documentation
├── tools/
│   ├── generate_icons.bat              # Windows batch script
│   ├── generate_icons.ps1              # PowerShell script
│   ├── convert_icons.py                # Python script (requires Inkscape)
│   └── install_icons.bat               # Installation script
└── ICON_SETUP_GUIDE.md                 # This guide
```

## 🚀 Quick Start (Recommended)

### Option 1: Use the Windows Scripts (Easiest)

1. **Generate Icons**:
   ```cmd
   tools\generate_icons.bat
   ```
   This will:
   - Open your SVG icon file
   - Open online icon generators in your browser
   - Guide you through the process

2. **Install Icons**:
   ```cmd
   tools\install_icons.bat
   ```
   This will:
   - Check if all icons are present
   - Copy Android icons to the correct locations
   - Copy iOS icons to the correct locations

### Option 2: Use PowerShell

```powershell
tools\generate_icons.ps1
```

### Option 3: Manual Process

If you prefer to do it manually:

1. **Generate Icons Online**:
   - Go to [App Icon Generator](https://appicon.co/)
   - Upload `assets/icons/welltrack_icon.svg`
   - Download the generated icon pack

2. **Place Icons**:
   - Extract the downloaded icons
   - Copy Android icons to `assets/icons/android/mipmap-*/`
   - Copy iOS icons to `assets/icons/ios/AppIcon.appiconset/`

3. **Install Icons**:
   - Run `tools\install_icons.bat`

## 📱 Required Icon Sizes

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

## 🔧 After Installing Icons

1. **Clean your project**:
   ```bash
   flutter clean
   ```

2. **Get dependencies**:
   ```bash
   flutter pub get
   ```

3. **Rebuild your app**:
   ```bash
   # For Android
   flutter build apk
   
   # For iOS
   flutter build ios
   ```

## 🎯 Testing the New Icon

1. **Install the app** on your device
2. **Check the home screen** - you should see the new WellTrack icon
3. **Check the app switcher** - the icon should appear there too
4. **Verify all sizes** work correctly on different devices

## 🛠️ Troubleshooting

### Icons Not Showing
- Ensure all required sizes are present
- Check file permissions and naming
- Clean and rebuild the project
- Verify icon files are not corrupted

### Missing Icons
- Run `tools\generate_icons.bat` to generate missing icons
- Use online tools if the script doesn't work
- Check the `assets/icons/` directory structure

### Build Errors
- Ensure `pubspec.yaml` includes the assets directory
- Check that all icon files are valid PNG images
- Verify the iOS Contents.json is correct

## 🌈 Customizing the Icon

The source SVG file (`assets/icons/welltrack_icon.svg`) can be modified to:

- Change colors in the gradient
- Adjust the heart, pulse, or leaf shapes
- Modify the background style
- Add or remove elements

After making changes, regenerate all icon sizes using the same process.

## 📚 Additional Resources

- **Flutter App Icons**: [Official Documentation](https://docs.flutter.dev/deployment/android#updating-the-app-icon)
- **Android Icon Guidelines**: [Material Design](https://material.io/design/platform-guidance/android-icons.html)
- **iOS Icon Guidelines**: [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/app-icon/)

## 🎉 Success!

Once completed, your WellTrack app will have a beautiful, professional icon that perfectly represents its health and wellness focus. The icon will be:

- ✅ Scalable across all device sizes
- ✅ Compliant with platform guidelines  
- ✅ Visually appealing and memorable
- ✅ Consistent with your app's purpose

---

**Need help?** Check the `assets/icons/README.md` file for detailed technical information, or run the provided scripts for automated assistance.
