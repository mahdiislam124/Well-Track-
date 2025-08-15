#!/usr/bin/env python3
"""
Icon converter for WellTrack app
Converts SVG to PNG icons in all required sizes
"""

import os
import subprocess
import sys

def check_dependencies():
    """Check if required tools are installed"""
    try:
        subprocess.run(['inkscape', '--version'], capture_output=True, check=True)
        print("✅ Inkscape found")
        return True
    except (subprocess.CalledProcessError, FileNotFoundError):
        print("❌ Inkscape not found. Please install Inkscape to convert SVG to PNG.")
        print("   Download from: https://inkscape.org/release/")
        return False

def create_directories():
    """Create the required directory structure"""
    dirs = [
        'assets/icons/android/mipmap-mdpi',
        'assets/icons/android/mipmap-hdpi',
        'assets/icons/android/mipmap-xhdpi',
        'assets/icons/android/mipmap-xxhdpi',
        'assets/icons/android/mipmap-xxxhdpi',
        'assets/icons/ios/AppIcon.appiconset',
    ]
    
    for dir_path in dirs:
        os.makedirs(dir_path, exist_ok=True)
        print(f"📁 Created directory: {dir_path}")

def convert_svg_to_png(svg_path, png_path, size):
    """Convert SVG to PNG using Inkscape"""
    try:
        cmd = [
            'inkscape',
            '--export-type=png',
            f'--export-filename={png_path}',
            f'--export-width={size}',
            f'--export-height={size}',
            svg_path
        ]
        
        result = subprocess.run(cmd, capture_output=True, text=True, check=True)
        print(f"✅ Converted to {size}x{size}: {png_path}")
        return True
        
    except subprocess.CalledProcessError as e:
        print(f"❌ Error converting to {size}x{size}: {e}")
        print(f"   Command output: {e.stderr}")
        return False

def generate_android_icons():
    """Generate Android mipmap icons"""
    print("\n📱 Generating Android icons...")
    
    android_sizes = {
        'mdpi': 48,
        'hdpi': 72,
        'xhdpi': 96,
        'xxhdpi': 144,
        'xxxhdpi': 192,
    }
    
    svg_path = 'assets/icons/welltrack_icon.svg'
    
    for density, size in android_sizes.items():
        png_path = f'assets/icons/android/mipmap-{density}/ic_launcher.png'
        convert_svg_to_png(svg_path, png_path, size)

def generate_ios_icons():
    """Generate iOS AppIcon icons"""
    print("\n🍎 Generating iOS icons...")
    
    ios_sizes = {
        'Icon-App-20x20@1x': 20,
        'Icon-App-20x20@2x': 40,
        'Icon-App-20x20@3x': 60,
        'Icon-App-29x29@1x': 29,
        'Icon-App-29x29@2x': 58,
        'Icon-App-29x29@3x': 87,
        'Icon-App-40x40@1x': 40,
        'Icon-App-40x40@2x': 80,
        'Icon-App-40x40@3x': 120,
        'Icon-App-60x60@2x': 120,
        'Icon-App-60x60@3x': 180,
        'Icon-App-76x76@1x': 76,
        'Icon-App-76x76@2x': 152,
        'Icon-App-83.5x83.5@2x': 167,
        'Icon-App-1024x1024@1x': 1024,
    }
    
    svg_path = 'assets/icons/welltrack_icon.svg'
    
    for filename, size in ios_sizes.items():
        png_path = f'assets/icons/ios/AppIcon.appiconset/{filename}.png'
        convert_svg_to_png(svg_path, png_path, size)

def create_ios_contents_json():
    """Create iOS Contents.json file"""
    print("\n📝 Creating iOS Contents.json...")
    
    contents_json = '''{
  "images" : [
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "20x20"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "29x29"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "40x40"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "60x60"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "60x60"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "20x20"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "29x29"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "40x40"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "76x76"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "83.5x83.5"
    },
    {
      "idiom" : "ios-marketing",
      "scale" : "1x",
      "size" : "1024x1024"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}'''
    
    ios_dir = 'assets/icons/ios/AppIcon.appiconset'
    with open(f'{ios_dir}/Contents.json', 'w') as f:
        f.write(contents_json)
    
    print("✅ Created iOS Contents.json")

def main():
    """Main function"""
    print("🎨 WellTrack Icon Generator")
    print("=" * 40)
    
    # Check dependencies
    if not check_dependencies():
        sys.exit(1)
    
    # Create directories
    create_directories()
    
    # Generate icons
    generate_android_icons()
    generate_ios_icons()
    
    # Create iOS metadata
    create_ios_contents_json()
    
    print("\n🎉 Icon generation completed!")
    print("\n📁 Generated icons:")
    print("   📱 Android: assets/icons/android/")
    print("   🍎 iOS: assets/icons/ios/AppIcon.appiconset/")
    print("   🎯 Source: assets/icons/welltrack_icon.svg")
    
    print("\n📋 Next steps:")
    print("   1. Copy Android icons to android/app/src/main/res/")
    print("   2. Copy iOS icons to ios/Runner/Assets.xcassets/AppIcon.appiconset/")
    print("   3. Clean and rebuild your app")

if __name__ == "__main__":
    main()
