import 'package:flutter/material.dart';
import 'package:mind_sprint/core/styles/app_colors.dart';
import 'package:mind_sprint/core/styles/app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBg,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,

      bottomNavigationBarTheme: _buildBottomNavTheme(isDark: false),
      bottomSheetTheme: _buildBottomSheetTheme(isDark: false),
      floatingActionButtonTheme: _buildFabTheme(isDark: false),

      colorScheme: const ColorScheme.light(
        primary: AppColors.lightBlue,
        secondary: AppColors.lightSecondary,
        tertiary: AppColors.lightTertiary,
        error: AppColors.lightRed,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextMain,
      ),

      textTheme: const TextTheme(
        displayLarge: AppFonts.h1B,
        headlineMedium: AppFonts.h2B,
        titleLarge: AppFonts.h3B,
        bodyLarge: AppFonts.mainTextB,
        bodyMedium: AppFonts.secondaryTextB,
      ),

      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.lightDivider),
        ),
      ),

      dividerTheme: const DividerThemeData(color: AppColors.lightDivider),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,

      bottomNavigationBarTheme: _buildBottomNavTheme(isDark: true),
      bottomSheetTheme: _buildBottomSheetTheme(isDark: true),
      floatingActionButtonTheme: _buildFabTheme(isDark: true),

      colorScheme: const ColorScheme.dark(
        primary: AppColors.blue,
        secondary: AppColors.secondary,
        tertiary: AppColors.tertiary,
        error: AppColors.red,
        surface: AppColors.primary,
        onSurface: AppColors.white,
      ),

      textTheme: const TextTheme(
        displayLarge: AppFonts.h1,
        headlineMedium: AppFonts.h2,
        titleLarge: AppFonts.h3,
        bodyLarge: AppFonts.mainText,
        bodyMedium: AppFonts.secondaryText,
      ),

      cardTheme: CardThemeData(
        color: AppColors.primary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.dividerColor),
        ),
      ),

      dividerTheme: const DividerThemeData(color: AppColors.dividerColor),
    );
  }

  static BottomNavigationBarThemeData _buildBottomNavTheme({
    required bool isDark,
  }) {
    final activeColor = isDark ? AppColors.secondary : AppColors.lightSecondary;

    return BottomNavigationBarThemeData(
      backgroundColor: isDark ? AppColors.background : AppColors.lightSurface,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      enableFeedback: false,

      selectedItemColor: activeColor,
      unselectedItemColor: isDark
          ? AppColors.textColorGray
          : AppColors.lightTextSecondary,

      selectedLabelStyle: isDark
          ? AppFonts.secondaryText.copyWith(
              fontWeight: FontWeight.bold,
              color: activeColor,
            )
          : AppFonts.secondaryTextB.copyWith(
              fontWeight: FontWeight.bold,
              color: activeColor,
            ),
      unselectedLabelStyle: isDark
          ? AppFonts.secondaryText
          : AppFonts.secondaryTextB,

      elevation: 10,
      mouseCursor: WidgetStateProperty.all(SystemMouseCursors.basic),
    );
  }

  static BottomSheetThemeData _buildBottomSheetTheme({required bool isDark}) {
    return BottomSheetThemeData(
      backgroundColor: isDark ? AppColors.primary : AppColors.lightSurface,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      showDragHandle: true,
      dragHandleColor: isDark ? AppColors.dividerColor : AppColors.lightDivider,
      elevation: 5,
      modalBackgroundColor: isDark ? AppColors.primary : AppColors.lightSurface,
    );
  }

  static FloatingActionButtonThemeData _buildFabTheme({required bool isDark}) {
    return FloatingActionButtonThemeData(
      backgroundColor: isDark ? AppColors.blue : AppColors.lightBlue,
      foregroundColor: AppColors.white,
      elevation: 4,
      shape: const CircleBorder(),
    );
  }
}
