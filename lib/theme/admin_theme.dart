import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminColors {
  // Ana renkler — BenAliz web sitesiyle aynı
  static const bg = Color(0xFFF9F5EE);        // cream
  static const surface = Color(0xFFFFFFFF);    // white
  static const card = Color(0xFFFFFFFF);       // white
  static const border = Color(0x2EB8860B);     // gold %18

  // Vurgu — BenAliz gold
  static const gold = Color(0xFFB8860B);
  static const goldLight = Color(0xFFF0D080);
  static const goldPale = Color(0xFFFBF3D8);
  static const deep = Color(0xFF1A1410);

  // Metin
  static const textPrimary = Color(0xFF2C2416);
  static const textSecondary = Color(0xFF7A6A52);
  static const textMuted = Color(0xFFAA9880);

  // Durum renkleri
  static const green = Color(0xFF059669);
  static const greenBg = Color(0xFFECFDF5);
  static const blue = Color(0xFF2563EB);
  static const blueBg = Color(0xFFEFF6FF);
  static const red = Color(0xFFDC2626);
  static const redBg = Color(0xFFFEF2F2);
  static const orange = Color(0xFFEA580C);

  // Tip renkleri (9 enneagram tipi)
  static const List<Color> typeColors = [
    Color(0xFF6366F1),
    Color(0xFFEC4899),
    Color(0xFFF59E0B),
    Color(0xFF8B5CF6),
    Color(0xFF06B6D4),
    Color(0xFF10B981),
    Color(0xFFF97316),
    Color(0xFFEF4444),
    Color(0xFF84CC16),
  ];
}

class AdminTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AdminColors.bg,
        colorScheme: const ColorScheme.light(
          primary: AdminColors.gold,
          surface: AdminColors.surface,
        ),
        textTheme: GoogleFonts.dmSansTextTheme(ThemeData.light().textTheme),
      );
}
