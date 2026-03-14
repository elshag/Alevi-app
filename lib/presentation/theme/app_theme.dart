import 'package:alevi/assets/text_styles.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Semantic theme extension. Access via [BuildContext.appTheme].
class AppTheme extends ThemeExtension<AppTheme> {
  const AppTheme({
    required this.black20,
    required this.backgroundSurface,
    required this.uiRed200,
    required this.uiRed400,
    required this.primaryDefault,
    required this.primaryDark,
    required this.primaryDarker,
    required this.primaryLighter,
    required this.primary600,
    required this.primary700,
    required this.primary800,
    required this.primary850,
    required this.primary900,
    required this.primary950,
    required this.orangeBrandDefault,
    required this.orangeBrandDark,
    required this.orangeBrandDarker,
    required this.orangeBrandLighter,
    required this.orangeBrand50,
    required this.orangeBrand400,
    required this.orangeBrand500,
    required this.orangeBrand600,
    required this.orangeBrand700,
    required this.orangeBrand800,
    required this.orangeBrand850,
    required this.orangeBrand900,
    required this.orangeBrand950,
    required this.accentYellowDefault,
    required this.accentYellowDark,
    required this.accentYellowDarker,
    required this.accentYellowLighter,
    required this.accentYellow600,
    required this.accentYellow700,
    required this.accentYellow800,
    required this.accentYellow850,
    required this.accentYellow900,
    required this.accentYellow950,
    required this.accentRedDefault,
    required this.accentRedDark,
    required this.accentRedDarker,
    required this.accentRedLighter,
    required this.accentRed600,
    required this.accentRed700,
    required this.accentRed800,
    required this.accentRed850,
    required this.accentRed900,
    required this.accentRed950,
    required this.successDefault,
    required this.successDark,
    required this.successDarker,
    required this.successLighter,
    required this.success600,
    required this.success700,
    required this.success800,
    required this.success850,
    required this.success900,
    required this.success950,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
  });

  final Color black20;
  final Color backgroundSurface;
  final Color uiRed200;
  final Color uiRed400;
  final Color primaryDefault;
  final Color primaryDark;
  final Color primaryDarker;
  final Color primaryLighter;
  final Color primary600;
  final Color primary700;
  final Color primary800;
  final Color primary850;
  final Color primary900;
  final Color primary950;
  final Color orangeBrandDefault;
  final Color orangeBrandDark;
  final Color orangeBrandDarker;
  final Color orangeBrandLighter;
  final Color orangeBrand50;
  final Color orangeBrand400;
  final Color orangeBrand500;
  final Color orangeBrand600;
  final Color orangeBrand700;
  final Color orangeBrand800;
  final Color orangeBrand850;
  final Color orangeBrand900;
  final Color orangeBrand950;
  final Color accentYellowDefault;
  final Color accentYellowDark;
  final Color accentYellowDarker;
  final Color accentYellowLighter;
  final Color accentYellow600;
  final Color accentYellow700;
  final Color accentYellow800;
  final Color accentYellow850;
  final Color accentYellow900;
  final Color accentYellow950;
  final Color accentRedDefault;
  final Color accentRedDark;
  final Color accentRedDarker;
  final Color accentRedLighter;
  final Color accentRed600;
  final Color accentRed700;
  final Color accentRed800;
  final Color accentRed850;
  final Color accentRed900;
  final Color accentRed950;
  final Color successDefault;
  final Color successDark;
  final Color successDarker;
  final Color successLighter;
  final Color success600;
  final Color success700;
  final Color success800;
  final Color success850;
  final Color success900;
  final Color success950;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;

  static AppTheme get light => AppTheme(
    black20: AppColors.black20,
    backgroundSurface: AppColors.greyBrand25,
    uiRed200: AppColors.uiRed200,
    uiRed400: AppColors.uiRed400,
    primaryDefault: AppColors.redBrand500,
    primaryDark: AppColors.redBrand600,
    primaryDarker: AppColors.redBrand700,
    primaryLighter: AppColors.redBrand200,
    primary600: AppColors.redBrand600,
    primary700: AppColors.redBrand700,
    primary800: AppColors.redBrand800,
    primary850: AppColors.redBrand850,
    primary900: AppColors.redBrand900,
    primary950: AppColors.redBrand950,
    orangeBrandDefault: AppColors.orangeBrand500,
    orangeBrandDark: AppColors.orangeBrand600,
    orangeBrandDarker: AppColors.orangeBrand700,
    orangeBrandLighter: AppColors.orangeBrand200,
    orangeBrand50: AppColors.orangeBrand50,
    orangeBrand400: AppColors.orangeBrand400,
    orangeBrand500: AppColors.orangeBrand500,
    orangeBrand600: AppColors.orangeBrand600,
    orangeBrand700: AppColors.orangeBrand700,
    orangeBrand800: AppColors.orangeBrand800,
    orangeBrand850: AppColors.orangeBrand850,
    orangeBrand900: AppColors.orangeBrand900,
    orangeBrand950: AppColors.orangeBrand950,
    accentYellowDefault: AppColors.yellowBrand500,
    accentYellowDark: AppColors.yellowBrand600,
    accentYellowDarker: AppColors.yellowBrand700,
    accentYellowLighter: AppColors.yellowBrand200,
    accentYellow600: AppColors.yellowBrand600,
    accentYellow700: AppColors.yellowBrand700,
    accentYellow800: AppColors.yellowBrand800,
    accentYellow850: AppColors.yellowBrand850,
    accentYellow900: AppColors.yellowBrand900,
    accentYellow950: AppColors.yellowBrand950,
    accentRedDefault: AppColors.redBrand500,
    accentRedDark: AppColors.redBrand600,
    accentRedDarker: AppColors.redBrand700,
    accentRedLighter: AppColors.redBrand200,
    accentRed600: AppColors.redBrand600,
    accentRed700: AppColors.redBrand700,
    accentRed800: AppColors.redBrand800,
    accentRed850: AppColors.redBrand850,
    accentRed900: AppColors.redBrand900,
    accentRed950: AppColors.redBrand950,
    successDefault: AppColors.uiGreen500,
    successDark: AppColors.uiGreen600,
    successDarker: AppColors.uiGreen700,
    successLighter: AppColors.uiGreen200,
    success600: AppColors.uiGreen600,
    success700: AppColors.uiGreen700,
    success800: AppColors.uiGreen800,
    success850: AppColors.uiGreen850,
    success900: AppColors.uiGreen900,
    success950: AppColors.uiGreen950,
    textPrimary: AppColors.greyBrand900,
    textSecondary: AppColors.greyBrand500,
    border: AppColors.greyBrand100,
  );

  @override
  AppTheme copyWith({
    Color? black20,
    Color? backgroundSurface,
    Color? uiRed200,
    Color? uiRed400,
    Color? primaryDefault,
    Color? primaryDark,
    Color? primaryDarker,
    Color? primaryLighter,
    Color? primary600,
    Color? primary700,
    Color? primary800,
    Color? primary850,
    Color? primary900,
    Color? primary950,
    Color? orangeBrandDefault,
    Color? orangeBrandDark,
    Color? orangeBrandDarker,
    Color? orangeBrandLighter,
    Color? orangeBrand50,
    Color? orangeBrand400,
    Color? orangeBrand500,
    Color? orangeBrand600,
    Color? orangeBrand700,
    Color? orangeBrand800,
    Color? orangeBrand850,
    Color? orangeBrand900,
    Color? orangeBrand950,
    Color? accentYellowDefault,
    Color? accentYellowDark,
    Color? accentYellowDarker,
    Color? accentYellowLighter,
    Color? accentYellow600,
    Color? accentYellow700,
    Color? accentYellow800,
    Color? accentYellow850,
    Color? accentYellow900,
    Color? accentYellow950,
    Color? accentRedDefault,
    Color? accentRedDark,
    Color? accentRedDarker,
    Color? accentRedLighter,
    Color? accentRed600,
    Color? accentRed700,
    Color? accentRed800,
    Color? accentRed850,
    Color? accentRed900,
    Color? accentRed950,
    Color? successDefault,
    Color? successDark,
    Color? successDarker,
    Color? successLighter,
    Color? success600,
    Color? success700,
    Color? success800,
    Color? success850,
    Color? success900,
    Color? success950,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
  }) {
    return AppTheme(
      black20: black20 ?? this.black20,
      backgroundSurface: backgroundSurface ?? this.backgroundSurface,
      uiRed200: uiRed200 ?? this.uiRed200,
      uiRed400: uiRed400 ?? this.uiRed400,
      primaryDefault: primaryDefault ?? this.primaryDefault,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryDarker: primaryDarker ?? this.primaryDarker,
      primaryLighter: primaryLighter ?? this.primaryLighter,
      primary600: primary600 ?? this.primary600,
      primary700: primary700 ?? this.primary700,
      primary800: primary800 ?? this.primary800,
      primary850: primary850 ?? this.primary850,
      primary900: primary900 ?? this.primary900,
      primary950: primary950 ?? this.primary950,
      orangeBrandDefault: orangeBrandDefault ?? this.orangeBrandDefault,
      orangeBrandDark: orangeBrandDark ?? this.orangeBrandDark,
      orangeBrandDarker: orangeBrandDarker ?? this.orangeBrandDarker,
      orangeBrandLighter: orangeBrandLighter ?? this.orangeBrandLighter,
      orangeBrand50: orangeBrand50 ?? this.orangeBrand50,
      orangeBrand400: orangeBrand400 ?? this.orangeBrand400,
      orangeBrand500: orangeBrand500 ?? this.orangeBrand500,
      orangeBrand600: orangeBrand600 ?? this.orangeBrand600,
      orangeBrand700: orangeBrand700 ?? this.orangeBrand700,
      orangeBrand800: orangeBrand800 ?? this.orangeBrand800,
      orangeBrand850: orangeBrand850 ?? this.orangeBrand850,
      orangeBrand900: orangeBrand900 ?? this.orangeBrand900,
      orangeBrand950: orangeBrand950 ?? this.orangeBrand950,
      accentYellowDefault: accentYellowDefault ?? this.accentYellowDefault,
      accentYellowDark: accentYellowDark ?? this.accentYellowDark,
      accentYellowDarker: accentYellowDarker ?? this.accentYellowDarker,
      accentYellowLighter: accentYellowLighter ?? this.accentYellowLighter,
      accentYellow600: accentYellow600 ?? this.accentYellow600,
      accentYellow700: accentYellow700 ?? this.accentYellow700,
      accentYellow800: accentYellow800 ?? this.accentYellow800,
      accentYellow850: accentYellow850 ?? this.accentYellow850,
      accentYellow900: accentYellow900 ?? this.accentYellow900,
      accentYellow950: accentYellow950 ?? this.accentYellow950,
      accentRedDefault: accentRedDefault ?? this.accentRedDefault,
      accentRedDark: accentRedDark ?? this.accentRedDark,
      accentRedDarker: accentRedDarker ?? this.accentRedDarker,
      accentRedLighter: accentRedLighter ?? this.accentRedLighter,
      accentRed600: accentRed600 ?? this.accentRed600,
      accentRed700: accentRed700 ?? this.accentRed700,
      accentRed800: accentRed800 ?? this.accentRed800,
      accentRed850: accentRed850 ?? this.accentRed850,
      accentRed900: accentRed900 ?? this.accentRed900,
      accentRed950: accentRed950 ?? this.accentRed950,
      successDefault: successDefault ?? this.successDefault,
      successDark: successDark ?? this.successDark,
      successDarker: successDarker ?? this.successDarker,
      successLighter: successLighter ?? this.successLighter,
      success600: success600 ?? this.success600,
      success700: success700 ?? this.success700,
      success800: success800 ?? this.success800,
      success850: success850 ?? this.success850,
      success900: success900 ?? this.success900,
      success950: success950 ?? this.success950,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
    );
  }

  @override
  AppTheme lerp(ThemeExtension<AppTheme>? other, double t) {
    if (other is! AppTheme) return this;
    return AppTheme(
      black20: Color.lerp(black20, other.black20, t)!,
      backgroundSurface: Color.lerp(
        backgroundSurface,
        other.backgroundSurface,
        t,
      )!,
      uiRed200: Color.lerp(uiRed200, other.uiRed200, t)!,
      uiRed400: Color.lerp(uiRed400, other.uiRed400, t)!,
      primaryDefault: Color.lerp(primaryDefault, other.primaryDefault, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryDarker: Color.lerp(primaryDarker, other.primaryDarker, t)!,
      primaryLighter: Color.lerp(primaryLighter, other.primaryLighter, t)!,
      primary600: Color.lerp(primary600, other.primary600, t)!,
      primary700: Color.lerp(primary700, other.primary700, t)!,
      primary800: Color.lerp(primary800, other.primary800, t)!,
      primary850: Color.lerp(primary850, other.primary850, t)!,
      primary900: Color.lerp(primary900, other.primary900, t)!,
      primary950: Color.lerp(primary950, other.primary950, t)!,
      orangeBrandDefault: Color.lerp(
        orangeBrandDefault,
        other.orangeBrandDefault,
        t,
      )!,
      orangeBrandDark: Color.lerp(orangeBrandDark, other.orangeBrandDark, t)!,
      orangeBrandDarker: Color.lerp(
        orangeBrandDarker,
        other.orangeBrandDarker,
        t,
      )!,
      orangeBrandLighter: Color.lerp(
        orangeBrandLighter,
        other.orangeBrandLighter,
        t,
      )!,
      orangeBrand50: Color.lerp(orangeBrand50, other.orangeBrand50, t)!,
      orangeBrand400: Color.lerp(orangeBrand400, other.orangeBrand400, t)!,
      orangeBrand500: Color.lerp(orangeBrand500, other.orangeBrand500, t)!,
      orangeBrand600: Color.lerp(orangeBrand600, other.orangeBrand600, t)!,
      orangeBrand700: Color.lerp(orangeBrand700, other.orangeBrand700, t)!,
      orangeBrand800: Color.lerp(orangeBrand800, other.orangeBrand800, t)!,
      orangeBrand850: Color.lerp(orangeBrand850, other.orangeBrand850, t)!,
      orangeBrand900: Color.lerp(orangeBrand900, other.orangeBrand900, t)!,
      orangeBrand950: Color.lerp(orangeBrand950, other.orangeBrand950, t)!,
      accentYellowDefault: Color.lerp(
        accentYellowDefault,
        other.accentYellowDefault,
        t,
      )!,
      accentYellowDark: Color.lerp(
        accentYellowDark,
        other.accentYellowDark,
        t,
      )!,
      accentYellowDarker: Color.lerp(
        accentYellowDarker,
        other.accentYellowDarker,
        t,
      )!,
      accentYellowLighter: Color.lerp(
        accentYellowLighter,
        other.accentYellowLighter,
        t,
      )!,
      accentYellow600: Color.lerp(accentYellow600, other.accentYellow600, t)!,
      accentYellow700: Color.lerp(accentYellow700, other.accentYellow700, t)!,
      accentYellow800: Color.lerp(accentYellow800, other.accentYellow800, t)!,
      accentYellow850: Color.lerp(accentYellow850, other.accentYellow850, t)!,
      accentYellow900: Color.lerp(accentYellow900, other.accentYellow900, t)!,
      accentYellow950: Color.lerp(accentYellow950, other.accentYellow950, t)!,
      accentRedDefault: Color.lerp(
        accentRedDefault,
        other.accentRedDefault,
        t,
      )!,
      accentRedDark: Color.lerp(accentRedDark, other.accentRedDark, t)!,
      accentRedDarker: Color.lerp(accentRedDarker, other.accentRedDarker, t)!,
      accentRedLighter: Color.lerp(
        accentRedLighter,
        other.accentRedLighter,
        t,
      )!,
      accentRed600: Color.lerp(accentRed600, other.accentRed600, t)!,
      accentRed700: Color.lerp(accentRed700, other.accentRed700, t)!,
      accentRed800: Color.lerp(accentRed800, other.accentRed800, t)!,
      accentRed850: Color.lerp(accentRed850, other.accentRed850, t)!,
      accentRed900: Color.lerp(accentRed900, other.accentRed900, t)!,
      accentRed950: Color.lerp(accentRed950, other.accentRed950, t)!,
      successDefault: Color.lerp(successDefault, other.successDefault, t)!,
      successDark: Color.lerp(successDark, other.successDark, t)!,
      successDarker: Color.lerp(successDarker, other.successDarker, t)!,
      successLighter: Color.lerp(successLighter, other.successLighter, t)!,
      success600: Color.lerp(success600, other.success600, t)!,
      success700: Color.lerp(success700, other.success700, t)!,
      success800: Color.lerp(success800, other.success800, t)!,
      success850: Color.lerp(success850, other.success850, t)!,
      success900: Color.lerp(success900, other.success900, t)!,
      success950: Color.lerp(success950, other.success950, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }

  // ---------------------------------------------------------------------------
  // Text styles (TextStyles + theme color). Use as context.appTheme.title4 etc.
  // ---------------------------------------------------------------------------

  TextStyle get title1 => TextStyles.title1.copyWith(color: textPrimary);
  TextStyle get title2 => TextStyles.title2.copyWith(color: textPrimary);
  TextStyle get title3 => TextStyles.title3.copyWith(color: textPrimary);
  TextStyle get title4 => TextStyles.title4.copyWith(color: textPrimary);
  TextStyle get subtitle1 => TextStyles.subtitle1.copyWith(color: textPrimary);
  TextStyle get subtitle2 => TextStyles.subtitle2.copyWith(color: textPrimary);
  TextStyle get subtitle3 => TextStyles.subtitle3.copyWith(color: textPrimary);
  TextStyle get subtitle4 => TextStyles.subtitle4.copyWith(color: textPrimary);
  TextStyle get uppercase1 =>
      TextStyles.uppercase1.copyWith(color: textPrimary);
  TextStyle get uppercase2 =>
      TextStyles.uppercase2.copyWith(color: textPrimary);
  TextStyle get uppercase2_2 =>
      TextStyles.uppercase2_2.copyWith(color: textPrimary);
  TextStyle get uppercase3 =>
      TextStyles.uppercase3.copyWith(color: textPrimary);
  TextStyle get uppercase4 =>
      TextStyles.uppercase4.copyWith(color: textPrimary);
  TextStyle get uppercase5 =>
      TextStyles.uppercase5.copyWith(color: textPrimary);
  TextStyle get uppercase6 =>
      TextStyles.uppercase6.copyWith(color: textPrimary);
  TextStyle get body1 => TextStyles.body1.copyWith(color: textPrimary);
  TextStyle get body2 => TextStyles.body2.copyWith(color: textPrimary);
  TextStyle get body3 => TextStyles.body3.copyWith(color: textPrimary);
  TextStyle get body3_2 => TextStyles.body3_2.copyWith(color: textPrimary);
  TextStyle get body4 => TextStyles.body4.copyWith(color: textPrimary);
  TextStyle get body5 => TextStyles.body5.copyWith(color: textPrimary);
  TextStyle get body6 => TextStyles.body6.copyWith(color: textPrimary);
  TextStyle get body7 => TextStyles.body7.copyWith(color: textPrimary);
  TextStyle get displayLarge => title1;
  TextStyle get displayMedium => title2;
  TextStyle get headlineLarge => title3;
  TextStyle get headlineMedium => subtitle1;
  TextStyle get titleLarge => title2;
  TextStyle get titleMedium => subtitle1;
  TextStyle get titleSmall => subtitle2;
  TextStyle get titleExtrasmall => subtitle3;
  TextStyle get titleExtraextrasmall => subtitle4;
  TextStyle get bodyLarge => body1;
  TextStyle get bodyMedium => body2;
  TextStyle get bodySmall => body3;
  TextStyle get bodySmall2 => body3_2;
  TextStyle get bodyXSmall => body4;
  TextStyle get bodyXXSmall => body5;
  TextStyle get bodyExtrasmall => body7;
  TextStyle get labelLarge => uppercase3;
  TextStyle get labelMedium => uppercase4;
  TextStyle get labelSmall => uppercase5;

  /// Secondary (muted) text styles. Use for captions, hints.
  TextStyle get body3Secondary =>
      TextStyles.body3.copyWith(color: textSecondary);
  TextStyle get body4Secondary =>
      TextStyles.body4.copyWith(color: textSecondary);

  /// ThemeData that uses this extension and semantic colors for Material.
  static ThemeData get theme {
    final appTheme = light;
    return ThemeData(
      useMaterial3: true,
      extensions: [appTheme],
      colorScheme: ColorScheme.light(
        primary: appTheme.primaryDefault,
        surface: appTheme.backgroundSurface,
        onSurface: appTheme.textPrimary,
        error: appTheme.uiRed400,
        onError: AppColors.white,
      ),
      scaffoldBackgroundColor: appTheme.backgroundSurface,
      fontFamily: TextStyles.fontFamily,
      textTheme: TextTheme(
        displayLarge: appTheme.displayLarge,
        displayMedium: appTheme.displayMedium,
        displaySmall: appTheme.title3,
        titleLarge: appTheme.title2,
        titleMedium: appTheme.titleMedium,
        bodyLarge: appTheme.bodyLarge,
        bodyMedium: appTheme.bodyMedium,
        bodySmall: appTheme.body3Secondary,
        labelSmall: appTheme.labelMedium,
        labelMedium: appTheme.labelMedium,
      ),
    );
  }
}

/// Extension to access [AppTheme] from [BuildContext].
extension AppThemeExtension on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>()!;
}
