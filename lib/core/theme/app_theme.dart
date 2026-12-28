import 'package:flutter/material.dart';

import 'app_color.dart';
import 'style.dart';

abstract final class AppTheme {
  static final ThemeData lightTheme = _buildTheme(
    brightness: Brightness.light,
    colorScheme: _lightColorScheme,
    colors: _lightThemeColors,
  );

  static final ThemeData darkTheme = _buildTheme(
    brightness: Brightness.dark,
    colorScheme: _darkColorScheme,
    colors: _darkThemeColors,
  );

  static const AppThemeColors _lightThemeColors = AppThemeColors(
    background: AppColors.background,
    banner: AppColors.banner,
    onBanner: AppColors.onBanner,
    surfaceVariant: AppColors.surfaceVariant,
    textSecondary: AppColors.textSecondary,
    line: AppColors.line,
    success: AppColors.success,
    warning: AppColors.warning,
    onWarning: AppColors.onWarning,
    onImage: AppColors.onImage,
    onImageSecondary: AppColors.onImageSecondary,
  );

  static const AppThemeColors _darkThemeColors = AppThemeColors(
    background: AppColors.darkBackground,
    banner: AppColors.darkBanner,
    onBanner: AppColors.darkOnBanner,
    surfaceVariant: AppColors.darkSurfaceVariant,
    textSecondary: AppColors.darkTextSecondary,
    line: AppColors.darkLine,
    success: AppColors.darkSuccess,
    warning: AppColors.darkWarning,
    onWarning: AppColors.darkOnWarning,
    onImage: AppColors.onImage,
    onImageSecondary: AppColors.onImageSecondary,
  );

  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.surfaceVariant,
    onPrimaryContainer: AppColors.onSurface,
    secondary: AppColors.warning,
    onSecondary: AppColors.onWarning,
    secondaryContainer: AppColors.surfaceVariant,
    onSecondaryContainer: AppColors.onSurface,
    tertiary: AppColors.warning,
    onTertiary: AppColors.onWarning,
    tertiaryContainer: AppColors.surfaceVariant,
    onTertiaryContainer: AppColors.onSurface,
    error: AppColors.error,
    onError: AppColors.onError,
    errorContainer: AppColors.surfaceVariant,
    onErrorContainer: AppColors.error,
    surface: AppColors.surface,
    onSurface: AppColors.onSurface,
    surfaceDim: AppColors.background,
    surfaceBright: AppColors.surface,
    surfaceContainerLowest: AppColors.surface,
    surfaceContainerLow: AppColors.surface,
    surfaceContainer: AppColors.surfaceVariant,
    surfaceContainerHigh: AppColors.surface,
    surfaceContainerHighest: AppColors.surface,
    onSurfaceVariant: AppColors.textSecondary,
    outline: AppColors.line,
    outlineVariant: AppColors.line,
    shadow: AppColors.onSurface,
    scrim: AppColors.onSurface,
    inverseSurface: AppColors.onSurface,
    onInverseSurface: AppColors.surface,
    inversePrimary: AppColors.primary,
    surfaceTint: AppColors.primary,
  );

  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkOnPrimary,
    primaryContainer: AppColors.darkSurfaceVariant,
    onPrimaryContainer: AppColors.darkOnSurface,
    secondary: AppColors.darkWarning,
    onSecondary: AppColors.darkOnWarning,
    secondaryContainer: AppColors.darkSurfaceVariant,
    onSecondaryContainer: AppColors.darkOnSurface,
    tertiary: AppColors.darkWarning,
    onTertiary: AppColors.darkOnWarning,
    tertiaryContainer: AppColors.darkSurfaceVariant,
    onTertiaryContainer: AppColors.darkOnSurface,
    error: AppColors.darkError,
    onError: AppColors.darkOnError,
    errorContainer: AppColors.darkSurfaceVariant,
    onErrorContainer: AppColors.darkError,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkOnSurface,
    surfaceDim: AppColors.darkBackground,
    surfaceBright: AppColors.darkSurface,
    surfaceContainerLowest: AppColors.darkSurface,
    surfaceContainerLow: AppColors.darkSurface,
    surfaceContainer: AppColors.darkSurfaceVariant,
    surfaceContainerHigh: AppColors.darkSurface,
    surfaceContainerHighest: AppColors.darkSurface,
    onSurfaceVariant: AppColors.darkTextSecondary,
    outline: AppColors.darkLine,
    outlineVariant: AppColors.darkLine,
    shadow: AppColors.darkOnSurface,
    scrim: AppColors.darkOnSurface,
    inverseSurface: AppColors.darkOnSurface,
    onInverseSurface: AppColors.darkSurface,
    inversePrimary: AppColors.darkPrimary,
    surfaceTint: AppColors.darkPrimary,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required AppThemeColors colors,
  }) {
    final textTheme = _buildTextTheme(colorScheme.onSurface);

    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: colors.background,
      primaryColor: colorScheme.primary,
      canvasColor: colors.background,
      cardColor: colorScheme.surface,
      dividerColor: colors.line,
      hintColor: colors.textSecondary,
      colorScheme: colorScheme,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[colors],
      iconTheme: IconThemeData(color: colorScheme.onSurface),
      primaryIconTheme: IconThemeData(color: colorScheme.onPrimary),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colorScheme.surface,
        hintStyle: AppTextStyles.style16Regular.copyWith(
          color: colors.textSecondary,
        ),
        labelStyle: AppTextStyles.style14Medium.copyWith(
          color: colors.textSecondary,
        ),
        floatingLabelStyle: AppTextStyles.style14Medium.copyWith(
          color: colorScheme.primary,
        ),
        errorStyle: AppTextStyles.style12RegularMuted.copyWith(
          color: colorScheme.error,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: AppTextStyles.style16SemiBoldOnPrimary,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.banner,
        foregroundColor: colors.onBanner,
        elevation: 0,
        titleTextStyle: AppTextStyles.style24SemiBold.copyWith(
          color: colors.onBanner,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dividerTheme: DividerThemeData(
        color: colors.line,
        thickness: 1,
        space: 1,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colors.textSecondary,
        selectedLabelStyle: AppTextStyles.style11MediumMuted.copyWith(
          color: colorScheme.primary,
        ),
        unselectedLabelStyle: AppTextStyles.style11MediumMuted.copyWith(
          color: colors.textSecondary,
        ),
        type: BottomNavigationBarType.fixed,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        titleTextStyle: AppTextStyles.style18SemiBold.copyWith(
          color: colorScheme.onSurface,
        ),
        contentTextStyle: AppTextStyles.style14Regular.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color defaultTextColor) {
    return TextTheme(
      displaySmall: AppTextStyles.style32SemiBold.copyWith(
        color: defaultTextColor,
      ),
      headlineLarge: AppTextStyles.style24SemiBold.copyWith(
        color: defaultTextColor,
      ),
      headlineMedium: AppTextStyles.style20SemiBold.copyWith(
        color: defaultTextColor,
      ),
      headlineSmall: AppTextStyles.style18SemiBold.copyWith(
        color: defaultTextColor,
      ),
      titleLarge: AppTextStyles.style22SemiBoldPrice.copyWith(
        color: defaultTextColor,
      ),
      titleMedium: AppTextStyles.style16Medium.copyWith(
        color: defaultTextColor,
      ),
      titleSmall: AppTextStyles.style14Medium.copyWith(color: defaultTextColor),
      bodyLarge: AppTextStyles.style16Regular.copyWith(color: defaultTextColor),
      bodyMedium: AppTextStyles.style14Regular.copyWith(
        color: defaultTextColor,
      ),
      bodySmall: AppTextStyles.style12RegularBody.copyWith(
        color: defaultTextColor,
      ),
      labelLarge: AppTextStyles.style16SemiBoldOnPrimary.copyWith(
        color: defaultTextColor,
      ),
      labelMedium: AppTextStyles.style14Medium.copyWith(
        color: defaultTextColor,
      ),
      labelSmall: AppTextStyles.style11MediumMuted.copyWith(
        color: defaultTextColor,
      ),
    );
  }
}

class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.background,
    required this.banner,
    required this.onBanner,
    required this.surfaceVariant,
    required this.textSecondary,
    required this.line,
    required this.success,
    required this.warning,
    required this.onWarning,
    required this.onImage,
    required this.onImageSecondary,
  });

  final Color background;
  final Color banner;
  final Color onBanner;
  final Color surfaceVariant;
  final Color textSecondary;
  final Color line;
  final Color success;
  final Color warning;
  final Color onWarning;
  final Color onImage;
  final Color onImageSecondary;

  static AppThemeColors of(BuildContext context) {
    final colors = Theme.of(context).extension<AppThemeColors>();
    assert(colors != null, 'AppThemeColors is missing from ThemeData.');
    return colors!;
  }

  @override
  AppThemeColors copyWith({
    Color? background,
    Color? banner,
    Color? onBanner,
    Color? surfaceVariant,
    Color? textSecondary,
    Color? line,
    Color? success,
    Color? warning,
    Color? onWarning,
    Color? onImage,
    Color? onImageSecondary,
  }) {
    return AppThemeColors(
      background: background ?? this.background,
      banner: banner ?? this.banner,
      onBanner: onBanner ?? this.onBanner,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      textSecondary: textSecondary ?? this.textSecondary,
      line: line ?? this.line,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      onImage: onImage ?? this.onImage,
      onImageSecondary: onImageSecondary ?? this.onImageSecondary,
    );
  }

  @override
  AppThemeColors lerp(AppThemeColors? other, double t) {
    if (other == null) {
      return this;
    }
    return t < 0.5 ? this : other;
  }
}
