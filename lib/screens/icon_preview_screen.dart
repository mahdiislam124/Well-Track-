import 'package:flutter/material.dart';
import '../utils/icon_generator.dart';

class IconPreviewScreen extends StatelessWidget {
  const IconPreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WellTrack Icon Preview'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'WellTrack App Icon Preview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'This is the new health-focused app icon featuring:\n'
              '• Heart symbol for health and care\n'
              '• Pulse line for monitoring\n'
              '• Leaf for wellness and nature\n'
              '• Modern gradient background',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            
            // Large preview
            Center(
              child: Column(
                children: [
                  const Text(
                    'Large Preview (1024x1024)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        width: 200,
                        height: 200,
                        child: WellTrackIconGenerator.buildIcon(size: 200),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Different sizes
            const Text(
              'Icon at Different Sizes:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                _buildSizePreview('48x48', 48),
                _buildSizePreview('72x72', 72),
                _buildSizePreview('96x96', 96),
                _buildSizePreview('144x144', 144),
                _buildSizePreview('192x192', 192),
              ],
            ),
            
            const SizedBox(height: 40),
            
            // Color scheme info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Icon Design Features:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  _buildColorInfo('Health Green', Color(0xFF4CAF50)),
                  _buildColorInfo('Medical Blue', Color(0xFF2196F3)),
                  _buildColorInfo('Wellness Purple', Color(0xFF9C27B0)),
                  const SizedBox(height: 10),
                  const Text('• Rounded corners for modern look'),
                  const Text('• White symbols for contrast'),
                  const Text('• Scalable vector-based design'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizePreview(String label, double size) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(4),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: SizedBox(
              width: size,
              height: size,
              child: WellTrackIconGenerator.buildIcon(size: size),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorInfo(String name, Color color) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text('$name: ${color.value.toRadixString(16).toUpperCase()}'),
      ],
    );
  }
}
