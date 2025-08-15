import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:io';
import 'dart:math' as math;

class WellTrackIconGenerator {
  static const double defaultSize = 1024.0;
  
  static Widget buildIcon({double size = defaultSize}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4CAF50), // Health green
            Color(0xFF2196F3), // Medical blue
            Color(0xFF9C27B0), // Wellness purple
          ],
        ),
        borderRadius: BorderRadius.circular(size * 0.2),
      ),
      child: Stack(
        children: [
          // Background pulse waves
          ...List.generate(3, (index) {
            return Positioned(
              left: size * 0.1 + (index * size * 0.15),
              top: size * 0.6,
              child: Container(
                width: size * 0.1,
                height: size * 0.2,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(size * 0.05),
                ),
              ),
            );
          }),
          
          // Main heart icon
          Positioned(
            left: size * 0.35,
            top: size * 0.25,
            child: CustomPaint(
              size: Size(size * 0.3, size * 0.3),
              painter: HeartPainter(),
            ),
          ),
          
          // Pulse line
          Positioned(
            left: size * 0.25,
            top: size * 0.65,
            child: CustomPaint(
              size: Size(size * 0.5, size * 0.2),
              painter: PulseLinePainter(),
            ),
          ),
          
          // Wellness symbol (leaf)
          Positioned(
            right: size * 0.15,
            top: size * 0.2,
            child: CustomPaint(
              size: Size(size * 0.15, size * 0.15),
              painter: LeafPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class HeartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    
    final path = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final width = size.width * 0.8;
    final height = size.height * 0.8;
    
    path.moveTo(centerX, centerY + height * 0.3);
    path.cubicTo(
      centerX - width * 0.5, centerY - height * 0.2,
      centerX - width * 0.5, centerY - height * 0.5,
      centerX, centerY - height * 0.5,
    );
    path.cubicTo(
      centerX + width * 0.5, centerY - height * 0.5,
      centerX + width * 0.5, centerY - height * 0.2,
      centerX, centerY + height * 0.3,
    );
    
    canvas.drawPath(path, paint);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PulseLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.height * 0.1
      ..strokeCap = StrokeCap.round;
    
    final path = Path();
    final points = [
      Offset(0, size.height * 0.5),
      Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.4, size.height * 0.7),
      Offset(size.width * 0.6, size.height * 0.2),
      Offset(size.width * 0.8, size.height * 0.6),
      Offset(size.width, size.height * 0.4),
    ];
    
    path.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    
    canvas.drawPath(path, paint);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LeafPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;
    
    final path = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    
    path.moveTo(centerX, centerY - size.height * 0.4);
    path.quadraticBezierTo(
      centerX + size.width * 0.3, centerY - size.height * 0.2,
      centerX + size.width * 0.4, centerY,
    );
    path.quadraticBezierTo(
      centerX + size.width * 0.3, centerY + size.height * 0.2,
      centerX, centerY + size.height * 0.4,
    );
    path.quadraticBezierTo(
      centerX - size.width * 0.3, centerY + size.height * 0.2,
      centerX - size.width * 0.4, centerY,
    );
    path.quadraticBezierTo(
      centerX - size.width * 0.3, centerY - size.height * 0.2,
      centerX, centerY - size.height * 0.4,
    );
    
    canvas.drawPath(path, paint);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
