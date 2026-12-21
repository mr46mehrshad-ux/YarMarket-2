import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class C {
  static const bg = Color(0xFF080706);
  static const card = Color(0xFF141110);
  static const card2 = Color(0xFF1C1814);
  static const gold = Color(0xFFD9A441);
  static const goldLight = Color(0xFFF3CF7A);
  static const goldDark = Color(0xFF8A6420);
  static const text = Color(0xFFF2E6CE);
  static const sub = Color(0xFF9B8E78);
  static const green = Color(0xFF5CC77A);
  static const red = Color(0xFFE5534B);
  static const blue = Color(0xFF4A90E2);
  static Color border([double a = .45]) => gold.withOpacity(a);
}

const goldGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [C.goldLight, C.gold, C.goldDark],
);

BoxDecoration cardDeco({double r = 16, bool glow = false, Color? fill}) =>
    BoxDecoration(
      color: fill ?? C.card,
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: C.border(.5), width: 1),
      boxShadow: glow
          ? [BoxShadow(color: C.gold.withOpacity(.25), blurRadius: 18)]
          : null,
    );

ThemeData buildTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  // فونت شبیه iOS برای فارسی: وزیرمتن (نزدیک‌ترین به SF Arabic)
  final tt = GoogleFonts.vazirmatnTextTheme(base.textTheme)
      .apply(bodyColor: C.text, displayColor: C.text);
  return base.copyWith(
    scaffoldBackgroundColor: C.bg,
    textTheme: tt,
    colorScheme: const ColorScheme.dark(
      primary: C.gold,
      secondary: C.goldLight,
      surface: C.card,
    ),
    splashFactory: NoSplash.splashFactory,
    dividerColor: C.border(.2),
  );
}

const faDigits = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
String fa(Object v) => v
    .toString()
    .replaceAllMapped(RegExp(r'\d'), (m) => faDigits[int.parse(m[0]!)]);
