import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const scaffold = Color(0xFFFAFAFA);
  static const surface = Color(0xFFFFFFFF);
  static const neutralFill = Color(0xFFF3F4F6);
  static const border = Color(0xFFE5E7EB);
  static const divider = Color(0xFFF3F4F6);
  static const ink = Color(0xFF111111);
  static const inkSecondary = Color(0xFF374151);
  static const muted = Color(0xFF5F6368);
  static const chevron = Color(0xFF9CA3AF);
  static const chipFill = Color(0xFFF8F9FA);
  static const darkPanel = Color(0xFF0D1B2A);
  static const countdownIcon = Color(0xFF5EEAD4);

  static const accent = Color(0xFF0F766E);
  static const accentStrong = Color(0xFF115E59);
  static const accentSoft = Color(0xFFE6F4F1);

  static const pastSurface = Color(0xFFF1F5F9);
  static const pastBorder = Color(0xFFCBD5E1);
  static const pastBadgeBg = Color(0xFFE2E8F0);
  static const pastInk = Color(0xFF475569);
  static const pastMuted = Color(0xFF64748B);

  static const shadow = Color(0x0F111111);
}

abstract final class AppText {
  static const tabular = [FontFeature.tabularFigures()];

  static const appBarTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  static const cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.ink,
  );

  static const meta = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
    fontFeatures: tabular,
  );

  static const sectionLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: AppColors.muted,
  );
}

abstract final class AppTheme {
  static const appBarHairline = PreferredSize(
    preferredSize: Size.fromHeight(1),
    child: ColoredBox(
      color: AppColors.border,
      child: SizedBox(height: 1, width: double.infinity),
    ),
  );

  static ThemeData get light {
    const scheme = ColorScheme.light(
      primary: AppColors.accent,
      onPrimary: Colors.white,
      secondary: AppColors.accentStrong,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      outline: AppColors.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.scaffold,
      splashFactory: InkRipple.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppText.appBarTitle,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: AppColors.shadow,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
