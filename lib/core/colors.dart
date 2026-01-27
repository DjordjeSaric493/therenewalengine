import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class AppColors {
  // Osnovne boje aplikacije (Dark Mode)
  static const Color background = Color(0xFF121417);
  static const Color surface = Color(0xFF1E2126);
  static const Color onSurface = Colors.white;

  // Onboarding specifične boje
  static const Color onboardingBackground = Color(
    0xFF181A20,
  ); // Tamnija za onboarding
  static const Color onboardingText = Color(
    0xFFB0B3B8,
  ); // Neutralna siva za tekst
  static const Color onboardingDotActive = Color(0xFFF5E6C8); // Bež (Edison)
  static const Color onboardingDotInactive = Color(0xFF44474F); // Tamno siva

  // Boje sfera
  static const Color physical = Color(0xFFF05454);
  static const Color physicalLight = Color(0xFFFF8A8A);
  static const Color mental = Color(0xFF3AB4F2);
  static const Color mentalLight = Color(0xFFB4E4FF);
  static const Color spiritual = Color(0xFF7DCE13);
  static const Color spiritualLight = Color(0xFFDFF6E4);
  static const Color social = Color(0xFFFFD369);
  static const Color socialLight = Color(0xFFFFF1AF);

  // Edisonova kartica
  static const Color edisonCard = Color(0xFFF5E6C8);
  static const Color edisonText = Color(0xFF3E2723);

  // Pomoćna funkcija za dobijanje boje na osnovu naziva sfere
  static Color getSphereColor(String sphereName) {
    switch (sphereName.toLowerCase()) {
      case 'physical':
      case 'fizička':
        return physical;
      case 'mental':
        return mental;
      case 'spiritual':
      case 'duhovna':
        return spiritual;
      case 'social':
      case 'socijalna':
        return social;
      default:
        return Colors.grey;
    }
  }
}
