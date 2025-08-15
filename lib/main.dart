import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'services/hive_service.dart';
import 'services/ai_health_service.dart';
import 'constants/app_theme.dart';
import 'screens/main_app_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  try {
    await HiveService.init();
    print('Hive initialized successfully');
  } catch (e) {
    print('Failed to initialize Hive: $e');
  }
  
  // Initialize AI Health Service
  try {
    await AIHealthService.initialize();
    print('AI Health Service initialized successfully');
  } catch (e) {
    print('Failed to initialize AI Health Service: $e');
  }
  
  runApp(const ProviderScope(child: WellTrackApp()));
}

class WellTrackApp extends StatelessWidget {
  const WellTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WellTrack',
      theme: AppTheme.lightTheme,
      home: const MainAppScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
