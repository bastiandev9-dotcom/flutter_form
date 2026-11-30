import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF0A0C10);
  static const Color surface = Color(0xFF12161D);
  static const Color card = Color(0xFF161B23);
  static const Color border = Color(0xFF252C38);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF0D080);
  static const Color goldDark = Color(0xFF1A1405);
  static const Color ivory = Color(0xFFF5F1E8);
  static const Color muted = Color(0xFF8B93A1);
  static const Color error = Color(0xFFE5484D);
}

class AppTheme {
  static const double radius = 16.0;

  static TextStyle _serif(TextStyle base) =>
      GoogleFonts.playfairDisplay(textStyle: base);

  static TextStyle _sans(TextStyle base) => GoogleFonts.inter(textStyle: base);

  static ThemeData get dark {
    final scheme = const ColorScheme.dark(
      primary: AppColors.gold,
      onPrimary: AppColors.goldDark,
      secondary: AppColors.goldLight,
      onSecondary: AppColors.goldDark,
      surface: AppColors.surface,
      onSurface: AppColors.ivory,
      onSurfaceVariant: AppColors.muted,
      error: AppColors.error,
      onError: Colors.white,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      surfaceContainerHighest: AppColors.card,
    );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      splashFactory: InkSparkle.splashFactory,
      textTheme: base.textTheme.copyWith(
        displaySmall: _serif(base.textTheme.displaySmall!).copyWith(
          color: AppColors.ivory,
          fontWeight: FontWeight.w700,
          height: 1.15,
        ),
        headlineMedium: _serif(base.textTheme.headlineMedium!).copyWith(
          color: AppColors.ivory,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
        titleLarge: _serif(base.textTheme.titleLarge!).copyWith(
          color: AppColors.ivory,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: _sans(base.textTheme.titleSmall!).copyWith(
          color: AppColors.muted,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.4,
        ),
        bodyLarge: _sans(base.textTheme.bodyLarge!).copyWith(
          color: AppColors.ivory,
          fontSize: 15,
          height: 1.5,
        ),
        bodyMedium: _sans(base.textTheme.bodyMedium!).copyWith(
          color: AppColors.muted,
          fontSize: 14,
          height: 1.5,
        ),
        bodySmall: _sans(base.textTheme.bodySmall!).copyWith(
          color: AppColors.muted,
          fontSize: 12.5,
          height: 1.5,
        ),
        labelLarge: _sans(base.textTheme.labelLarge!).copyWith(
          color: AppColors.ivory,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: _sans(const TextStyle()).copyWith(color: AppColors.muted),
        labelStyle: _sans(const TextStyle()).copyWith(color: AppColors.muted),
        floatingLabelStyle: _sans(
          const TextStyle(),
        ).copyWith(color: AppColors.goldLight),
        prefixIconColor: AppColors.muted,
        border: _outline(AppColors.border),
        enabledBorder: _outline(AppColors.border),
        focusedBorder: _outline(AppColors.gold, width: 1.5),
        errorBorder: _outline(AppColors.error, width: 1),
        focusedErrorBorder: _outline(AppColors.error, width: 1.5),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.gold),
          foregroundColor: const WidgetStatePropertyAll(AppColors.goldDark),
          elevation: const WidgetStatePropertyAll(0),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          textStyle: WidgetStatePropertyAll(
            _sans(const TextStyle()).copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.gold
              : Colors.transparent,
        ),
        checkColor: const WidgetStatePropertyAll(AppColors.goldDark),
        side: const BorderSide(color: AppColors.border, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surface,
        contentTextStyle: _sans(
          const TextStyle(),
        ).copyWith(color: AppColors.ivory),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.gold,
          textStyle: _sans(const TextStyle()).copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
      ),
    );
  }

  static OutlineInputBorder _outline(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
