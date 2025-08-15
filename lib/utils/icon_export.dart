import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'icon_generator.dart';

class IconExporter {
  static Future<void> exportIcons() async {
    try {
      // Get the temporary directory
      final tempDir = await getTemporaryDirectory();
      final iconDir = Directory('${tempDir.path}/welltrack_icons');
      
      if (!await iconDir.exists()) {
        await iconDir.create(recursive: true);
      }
      
      print('Exporting icons to: ${iconDir.path}');
      
      // Android mipmap sizes
      final androidSizes = {
        'mdpi': 48.0,
        'hdpi': 72.0,
        'xhdpi': 96.0,
        'xxhdpi': 144.0,
        'xxxhdpi': 192.0,
      };
      
      // iOS AppIcon sizes
      final iosSizes = {
        '20x20@1x': 20.0,
        '20x20@2x': 40.0,
        '20x20@3x': 60.0,
        '29x29@1x': 29.0,
        '29x29@2x': 58.0,
        '29x29@3x': 87.0,
        '40x40@1x': 40.0,
        '40x40@2x': 80.0,
        '40x40@3x': 120.0,
        '60x60@2x': 120.0,
        '60x60@3x': 180.0,
        '76x76@1x': 76.0,
        '76x76@2x': 152.0,
        '83.5x83.5@2x': 167.0,
        '1024x1024@1x': 1024.0,
      };
      
      // Export Android icons
      print('\nExporting Android icons...');
      for (final entry in androidSizes.entries) {
        final fileName = 'ic_launcher_${entry.key}.png';
        final filePath = '${iconDir.path}/android/$fileName';
        
        await _exportIcon(
          size: entry.value,
          filePath: filePath,
          density: entry.key,
        );
      }
      
      // Export iOS icons
      print('\nExporting iOS icons...');
      for (final entry in iosSizes.entries) {
        final fileName = 'Icon-App-${entry.key}.png';
        final filePath = '${iconDir.path}/ios/$fileName';
        
        await _exportIcon(
          size: entry.value,
          filePath: filePath,
          density: entry.key,
        );
      }
      
      // Export main icon
      final mainIconPath = '${iconDir.path}/welltrack_icon_1024.png';
      await _exportIcon(
        size: 1024.0,
        filePath: mainIconPath,
        density: 'main',
      );
      
      print('\n✅ All icons exported successfully!');
      print('📁 Icons saved to: ${iconDir.path}');
      print('\n📱 Android icons: ${iconDir.path}/android/');
      print('🍎 iOS icons: ${iconDir.path}/ios/');
      print('🎯 Main icon: $mainIconPath');
      
    } catch (e) {
      print('❌ Error exporting icons: $e');
    }
  }
  
  static Future<void> _exportIcon({
    required double size,
    required String filePath,
    required String density,
  }) async {
    try {
      // Create the directory if it doesn't exist
      final file = File(filePath);
      final dir = file.parent;
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      
      // Build the icon widget
      final iconWidget = WellTrackIconGenerator.buildIcon(size: size);
      
      // Convert to image
      final imageData = await _widgetToImageData(iconWidget, size);
      
      // Save to file
      await file.writeAsBytes(imageData);
      
      print('✅ Exported $density icon (${size.toInt()}x${size.toInt()}) to: $filePath');
      
    } catch (e) {
      print('❌ Error exporting $density icon: $e');
    }
  }
  
  static Future<Uint8List> _widgetToImageData(Widget widget, double size) async {
    final repaintBoundary = RepaintBoundary(
      child: Material(
        color: Colors.transparent,
        child: widget,
      ),
    );
    
    final pipelineOwner = PipelineOwner();
    final buildOwner = BuildOwner(focusManager: FocusManager());
    
    final rootElement = RenderObjectToWidgetAdapter<RenderBox>(
      container: RenderBox(),
      child: repaintBoundary,
    ).attachToRenderTree(buildOwner);
    
    buildOwner.buildScope(rootElement);
    buildOwner.finalizeTree();
    
    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();
    
    final boundary = rootElement.findRenderObjectChild<RenderRepaintBoundary>();
    final image = await boundary!.toImage(pixelRatio: 1.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    
    return byteData!.buffer.asUint8List();
  }
}
