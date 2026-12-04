import 'package:material_ui/material_ui.dart';

/// 60-30-10 Split-Complementary Calm Academic Palette for SY Kaung Chemistry.
class ChemColors {
  final bool isDark;
  final Color bg;
  final Color surface;
  final Color surface2;
  final Color border;
  final Color borderStrong;
  final Color ink;
  final Color ink2;
  final Color ink3;
  final Color primary;
  final Color primaryFg;
  final Color primarySoft;
  final Color ochre;
  final Color ochreSoft;
  final Color ok;
  final Color okSoft;
  final Color err;
  final Color errSoft;
  final Color plum;
  final Color plumSoft;

  const ChemColors({
    required this.isDark,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.border,
    required this.borderStrong,
    required this.ink,
    required this.ink2,
    required this.ink3,
    required this.primary,
    required this.primaryFg,
    required this.primarySoft,
    required this.ochre,
    required this.ochreSoft,
    required this.ok,
    required this.okSoft,
    required this.err,
    required this.errSoft,
    required this.plum,
    required this.plumSoft,
  });

  static const ChemColors light = ChemColors(
    isDark: false,
    bg: Color(0xFFF7F6F2),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFEEF1F6),
    border: Color(0x161D2939),
    borderStrong: Color(0x281D2939),
    ink: Color(0xFF1A222E),
    ink2: Color(0xFF526074),
    ink3: Color(0xFF8391A5),
    primary: Color(0xFF2B4C7E),
    primaryFg: Color(0xFFFFFFFF),
    primarySoft: Color(0x1A2B4C7E),
    ochre: Color(0xFFB5762B),
    ochreSoft: Color(0x1FB5762B),
    ok: Color(0xFF2E7D5B),
    okSoft: Color(0x1C2E7D5B),
    err: Color(0xFFB84A39),
    errSoft: Color(0x1CB84A39),
    plum: Color(0xFF6B4E84),
    plumSoft: Color(0x1C6B4E84),
  );

  static const ChemColors dark = ChemColors(
    isDark: true,
    bg: Color(0xFF11141A),
    surface: Color(0xFF191E27),
    surface2: Color(0xFF222936),
    border: Color(0x16E2E8F0),
    borderStrong: Color(0x28E2E8F0),
    ink: Color(0xFFEEF2F7),
    ink2: Color(0xFF9AA7BA),
    ink3: Color(0xFF68758A),
    primary: Color(0xFF7CA6E8),
    primaryFg: Color(0xFF0F1724),
    primarySoft: Color(0x267CA6E8),
    ochre: Color(0xFFE0A458),
    ochreSoft: Color(0x28E0A458),
    ok: Color(0xFF58B88E),
    okSoft: Color(0x2858B88E),
    err: Color(0xFFE07A6B),
    errSoft: Color(0x28E07A6B),
    plum: Color(0xFFB794D6),
    plumSoft: Color(0x28B794D6),
  );

  static ChemColors of(bool isDark) => isDark ? dark : light;
}

class ChemTheme {
  static ThemeData build(bool isDark) {
    final c = ChemColors.of(isDark);
    final base = isDark ? ThemeData.dark() : ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: c.bg,
      colorScheme: ColorScheme(
        brightness: isDark ? Brightness.dark : Brightness.light,
        primary: c.primary,
        onPrimary: c.primaryFg,
        secondary: c.ochre,
        onSecondary: c.primaryFg,
        error: c.err,
        onError: Colors.white,
        surface: c.surface,
        onSurface: c.ink,
      ),
      cardColor: c.surface,
      dividerColor: c.border,
      splashFactory: InkSparkle.splashFactory,
      textTheme: base.textTheme.apply(bodyColor: c.ink, displayColor: c.ink),
    );
  }
}
