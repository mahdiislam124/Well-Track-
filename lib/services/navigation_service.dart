import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  static NavigatorState get navigator => navigatorKey.currentState!;
  
  static Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return navigator.pushNamed<T>(routeName, arguments: arguments);
  }
  
  static Future<T?> pushReplacementNamed<T>(String routeName, {Object? arguments}) {
    return navigator.pushReplacementNamed<T, void>(routeName, arguments: arguments);
  }
  
  static void pop<T>([T? result]) {
    return navigator.pop<T>(result);
  }
  
  static Future<T?> push<T>(Route<T> route) {
    return navigator.push<T>(route);
  }
  
  static Future<T?> pushReplacement<T>(Route<T> route) {
    return navigator.pushReplacement<T, void>(route);
  }
  
  static void popUntil(String routeName) {
    navigator.popUntil(ModalRoute.withName(routeName));
  }
  
  static void popToFirst() {
    navigator.popUntil((route) => route.isFirst);
  }
}

// Route names
class AppRoutes {
  static const String home = '/';
  static const String dailyLog = '/daily-log';
  static const String deviceData = '/device-data';
  static const String healthEvents = '/health-events';
  static const String recommendations = '/recommendations';
  static const String profile = '/profile';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String authWrapper = '/auth-wrapper';
} 