import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() async {
  print('🎨 Generating WellTrack App Icons...\n');
  
  try {
    // Create output directories
    final outputDir = Directory('assets/icons');
    if (!await outputDir.exists()) {
      await outputDir.create(recursive: true);
    }
    
    // Android mipmap directories
    final androidDirs = [
      'android/mipmap-mdpi',
      'android/mipmap-hdpi',
      'android/mipmap-xhdpi',
      'android/mipmap-xxhdpi',
      'android/mipmap-xxxhdpi',
    ];
    
    for (final dir in androidDirs) {
      final fullPath = '${outputDir.path}/$dir';
      if (!await Directory(fullPath).exists()) {
        await Directory(fullPath).create(recursive: true);
      }
    }
    
    // iOS AppIcon directory
    final iosDir = '${outputDir.path}/ios/AppIcon.appiconset';
    if (!await Directory(iosDir).exists()) {
      await Directory(iosDir).create(recursive: true);
    }
    
    // Generate Android icons
    print('📱 Generating Android icons...');
    final androidSizes = {
      'mdpi': 48,
      'hdpi': 72,
      'xhdpi': 96,
      'xxhdpi': 144,
      'xxxhdpi': 192,
    };
    
    for (final entry in androidSizes.entries) {
      final iconData = await _generateIcon(entry.value);
      final filePath = '${outputDir.path}/android/mipmap-${entry.key}/ic_launcher.png';
      await File(filePath).writeAsBytes(iconData);
      print('✅ Generated ${entry.key} icon (${entry.value}x${entry.value})');
    }
    
    // Generate iOS icons
    print('\n🍎 Generating iOS icons...');
    final iosSizes = {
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
    };
    
    for (final entry in iosSizes.entries) {
      final iconData = await _generateIcon(entry.value);
      final filePath = '$iosDir/${entry.key}.png';
      await File(filePath).writeAsBytes(iconData);
      print('✅ Generated ${entry.key} icon (${entry.value}x${entry.value})');
    }
    
    // Generate main icon
    print('\n🎯 Generating main icon...');
    final mainIconData = await _generateIcon(1024);
    final mainIconPath = '${outputDir.path}/welltrack_icon_1024.png';
    await File(mainIconPath).writeAsBytes(mainIconData);
    print('✅ Generated main icon (1024x1024)');
    
    // Create iOS Contents.json
    await _createIOSContentsJson(iosDir);
    
    print('\n🎉 All icons generated successfully!');
    print('📁 Icons saved to: ${outputDir.path}');
    print('\n📱 Android: ${outputDir.path}/android/');
    print('🍎 iOS: $iosDir');
    print('🎯 Main: $mainIconPath');
    
  } catch (e) {
    print('❌ Error generating icons: $e');
  }
}

Future<Uint8List> _generateIcon(int size) async {
  // Create a simple health-focused icon
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  
  // Background gradient
  final paint = Paint()
    ..shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF4CAF50), // Health green
        Color(0xFF2196F3), // Medical blue
        Color(0xFF9C27B0), // Wellness purple
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()));
  
  // Draw rounded rectangle background
  final rect = RRect.fromRectAndRadius(
    Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()),
    Radius.circular(size * 0.2),
  );
  canvas.drawRRect(rect, paint);
  
  // Draw heart symbol
  _drawHeart(canvas, size);
  
  // Draw pulse line
  _drawPulseLine(canvas, size);
  
  // Draw wellness leaf
  _drawLeaf(canvas, size);
  
  final picture = recorder.endRecording();
  final image = await picture.toImage(size, size);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  
  return byteData!.buffer.asUint8List();
}

void _drawHeart(Canvas canvas, int size) {
  final paint = Paint()
    ..color = Colors.white
    ..style = PaintingStyle.fill;
  
  final path = Path();
  final centerX = size / 2.0;
  final centerY = size / 2.0;
  final heartSize = size * 0.3;
  
  path.moveTo(centerX, centerY + heartSize * 0.3);
  path.cubicTo(
    centerX - heartSize * 0.5, centerY - heartSize * 0.2,
    centerX - heartSize * 0.5, centerY - heartSize * 0.5,
    centerX, centerY - heartSize * 0.5,
  );
  path.cubicTo(
    centerX + heartSize * 0.5, centerY - heartSize * 0.5,
    centerX + heartSize * 0.5, centerY - heartSize * 0.2,
    centerX, centerY + heartSize * 0.3,
  );
  
  canvas.drawPath(path, paint);
}

void _drawPulseLine(Canvas canvas, int size) {
  final paint = Paint()
    ..color = Colors.white
    ..style = PaintingStyle.stroke
    ..strokeWidth = size * 0.08
    ..strokeCap = StrokeCap.round;
  
  final path = Path();
  final startX = size * 0.25;
  final endX = size * 0.75;
  final centerY = size * 0.65;
  final amplitude = size * 0.15;
  
  path.moveTo(startX, centerY);
  path.lineTo(startX + size * 0.1, centerY - amplitude);
  path.lineTo(startX + size * 0.2, centerY + amplitude * 0.5);
  path.lineTo(startX + size * 0.3, centerY - amplitude * 0.8);
  path.lineTo(startX + size * 0.4, centerY + amplitude * 0.3);
  path.lineTo(endX, centerY);
  
  canvas.drawPath(path, paint);
}

void _drawLeaf(Canvas canvas, int size) {
  final paint = Paint()
    ..color = Colors.white.withOpacity(0.8)
    ..style = PaintingStyle.fill;
  
  final path = Path();
  final centerX = size * 0.8;
  final centerY = size * 0.25;
  final leafSize = size * 0.15;
  
  path.moveTo(centerX, centerY - leafSize * 0.4);
  path.quadraticBezierTo(
    centerX + leafSize * 0.3, centerY - leafSize * 0.2,
    centerX + leafSize * 0.4, centerY,
  );
  path.quadraticBezierTo(
    centerX + leafSize * 0.3, centerY + leafSize * 0.2,
    centerX, centerY + leafSize * 0.4,
  );
  path.quadraticBezierTo(
    centerX - leafSize * 0.3, centerY + leafSize * 0.2,
    centerX - leafSize * 0.4, centerY,
  );
  path.quadraticBezierTo(
    centerX - leafSize * 0.3, centerY - leafSize * 0.2,
    centerX, centerY - leafSize * 0.4,
  );
  
  canvas.drawPath(path, paint);
}

Future<void> _createIOSContentsJson(String iosDir) async {
  final contentsJson = '''{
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
}''';
  
  await File('$iosDir/Contents.json').writeAsString(contentsJson);
  print('✅ Created iOS Contents.json');
}
