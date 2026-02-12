import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class Utils {
  static Color? stringToColor(String color) {
    final hex = int.tryParse(color.substring(6, 16));
    if (hex == null) return null;
    return Color(hex);
  }

  static Future<String> determineInitialRoute() async {
    final prefs = await SharedPreferences.getInstance();
    final isLogin = prefs.getBool("is_login") ?? false;
    if (isLogin) {
      return '/bottomBar';
    } else {
      return '/onboarding';
    }
  }
}
