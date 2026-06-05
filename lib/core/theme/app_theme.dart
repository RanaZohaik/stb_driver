import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_palette.dart';

// ─────────────────────────────────────────────────────────────────────────────
// THEME BUILDER
// ─────────────────────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildLight();
  static ThemeData get dark => _buildDark();

  // ─── Light ───────────────────────────────────────────────────────────────
  static ThemeData _buildLight() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.bg,
        canvasColor: AppColors.surface,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          secondary: AppColors.secondary,
          onSecondary: Colors.white,
          surface: AppColors.surface,
          onSurface: AppColors.text,
          error: AppColors.error,
          onError: Colors.white,
          outline: AppColors.border,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.text,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          centerTitle: true,
          shadowColor: AppColors.border,
          iconTheme: IconThemeData(color: AppColors.text),
          titleTextStyle: TextStyle(
            color: AppColors.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.3),
            elevation: 0,
            shadowColor: Colors.transparent,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            minimumSize: const Size(double.infinity, 52),
            side: const BorderSide(color: AppColors.primary, width: 1.5),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surface,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppColors.primary, width: 1.5)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error)),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
          labelStyle: const TextStyle(color: AppColors.textSecond),
          floatingLabelStyle: const TextStyle(color: AppColors.primary),
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: AppColors.border)),
        ),
        dividerTheme: const DividerThemeData(
            color: AppColors.border, thickness: 1, space: 0),
        listTileTheme: const ListTileThemeData(
          iconColor: AppColors.primary,
          textColor: AppColors.text,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        ),
        iconTheme: const IconThemeData(color: AppColors.textSecond),
        dialogTheme: DialogThemeData(
          backgroundColor: AppColors.surface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          titleTextStyle: const TextStyle(
              color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w700),
          contentTextStyle: const TextStyle(
              color: AppColors.textSecond, fontSize: 14, height: 1.5),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.text,
          contentTextStyle: const TextStyle(color: Colors.white),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          behavior: SnackBarBehavior.floating,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.selected)
                  ? Colors.white
                  : AppColors.muted),
          trackColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.selected)
                  ? AppColors.primary
                  : AppColors.border),
        ),
        textTheme: GoogleFonts.interTextTheme(const TextTheme(
          headlineLarge: TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5),
          headlineMedium: TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3),
          headlineSmall:
              TextStyle(color: AppColors.text, fontWeight: FontWeight.w700),
          titleLarge:
              TextStyle(color: AppColors.text, fontWeight: FontWeight.w600),
          titleMedium:
              TextStyle(color: AppColors.text, fontWeight: FontWeight.w600),
          titleSmall:
              TextStyle(color: AppColors.text, fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(color: AppColors.text, height: 1.5),
          bodyMedium: TextStyle(color: AppColors.textSecond, height: 1.5),
          bodySmall: TextStyle(color: AppColors.muted, height: 1.4),
          labelLarge:
              TextStyle(color: AppColors.text, fontWeight: FontWeight.w600),
        )),
      );

  // ─── Dark ────────────────────────────────────────────────────────────────
  static ThemeData _buildDark() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppDarkColors.bg,
        canvasColor: AppDarkColors.surface,
        colorScheme: const ColorScheme.dark(
          primary: AppDarkColors.primary,
          onPrimary: Colors.white,
          secondary: AppDarkColors.secondary,
          onSecondary: Colors.white,
          surface: AppDarkColors.surface,
          onSurface: AppDarkColors.text,
          error: AppDarkColors.error,
          onError: AppDarkColors.bg,
          outline: AppDarkColors.border,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppDarkColors.surface,
          foregroundColor: AppDarkColors.text,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          centerTitle: true,
          iconTheme: IconThemeData(color: AppDarkColors.text),
          titleTextStyle: TextStyle(
            color: AppDarkColors.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppDarkColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.3),
            elevation: 0,
            shadowColor: Colors.transparent,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppDarkColors.primary,
            minimumSize: const Size(double.infinity, 52),
            side: const BorderSide(color: AppDarkColors.primary, width: 1.5),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppDarkColors.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppDarkColors.surfaceAlt,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppDarkColors.border)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppDarkColors.border)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppDarkColors.primary, width: 1.5)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppDarkColors.error)),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppDarkColors.error, width: 1.5)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          hintStyle: const TextStyle(color: AppDarkColors.muted, fontSize: 14),
          labelStyle: const TextStyle(color: AppDarkColors.textSecond),
          floatingLabelStyle: const TextStyle(color: AppDarkColors.primary),
        ),
        cardTheme: CardThemeData(
          color: AppDarkColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: AppDarkColors.border)),
        ),
        dividerTheme: const DividerThemeData(
            color: AppDarkColors.border, thickness: 1, space: 0),
        listTileTheme: const ListTileThemeData(
          iconColor: AppDarkColors.primary,
          textColor: AppDarkColors.text,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        ),
        iconTheme: const IconThemeData(color: AppDarkColors.textSecond),
        dialogTheme: DialogThemeData(
          backgroundColor: AppDarkColors.surface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          titleTextStyle: const TextStyle(
              color: AppDarkColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700),
          contentTextStyle: const TextStyle(
              color: AppDarkColors.textSecond, fontSize: 14, height: 1.5),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppDarkColors.surface,
          contentTextStyle: const TextStyle(color: AppDarkColors.text),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          behavior: SnackBarBehavior.floating,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.selected)
                  ? Colors.white
                  : AppDarkColors.muted),
          trackColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.selected)
                  ? AppDarkColors.primary
                  : AppDarkColors.border),
        ),
        textTheme: GoogleFonts.interTextTheme(const TextTheme(
          headlineLarge: TextStyle(
              color: AppDarkColors.text,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5),
          headlineMedium: TextStyle(
              color: AppDarkColors.text,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3),
          headlineSmall:
              TextStyle(color: AppDarkColors.text, fontWeight: FontWeight.w700),
          titleLarge:
              TextStyle(color: AppDarkColors.text, fontWeight: FontWeight.w600),
          titleMedium:
              TextStyle(color: AppDarkColors.text, fontWeight: FontWeight.w600),
          titleSmall:
              TextStyle(color: AppDarkColors.text, fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(color: AppDarkColors.text, height: 1.5),
          bodyMedium: TextStyle(color: AppDarkColors.textSecond, height: 1.5),
          bodySmall: TextStyle(color: AppDarkColors.muted, height: 1.4),
          labelLarge:
              TextStyle(color: AppDarkColors.text, fontWeight: FontWeight.w600),
        )),
      );
}
