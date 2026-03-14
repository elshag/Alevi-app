import 'package:flutter/material.dart';

/// Raw palette used by app UI and [AppTheme].
/// Use [AppTheme] via [BuildContext.appTheme] for semantic colors in UI.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Black & White
  // ---------------------------------------------------------------------------

  static const Color black = Color(0xFF000000);
  static const Color black20 = Color(0x33000000);
  static const Color white = Color(0xFFFFFFFF);

  // ---------------------------------------------------------------------------
  // Red brand (used by app_theme + priorityHigh)
  // ---------------------------------------------------------------------------

  static const Color redBrand200 = Color(0xFFF28E86);
  static const Color redBrand500 = Color(0xFFE94235);
  static const Color redBrand600 = Color(0xFFD23B30);
  static const Color redBrand700 = Color(0xFFBA352A);
  static const Color redBrand800 = Color(0xFFA32E25);
  static const Color redBrand850 = Color(0xFF8C2820);
  static const Color redBrand900 = Color(0xFF5D1A15);
  static const Color redBrand950 = Color(0xFF2F0D0B);

  // ---------------------------------------------------------------------------
  // Orange brand (used by app_theme + priorityMedium, afternoonColor)
  // ---------------------------------------------------------------------------

  static const Color orangeBrand50 = Color(0xFFFDE7D5);
  static const Color orangeBrand200 = Color(0xFFF8B682);
  static const Color orangeBrand400 = Color(0xFFF4862F);
  static const Color orangeBrand500 = Color(0xFFE46500);
  static const Color orangeBrand600 = Color(0xFFCE5B00);
  static const Color orangeBrand700 = Color(0xFFB14E00);
  static const Color orangeBrand800 = Color(0xFF954200);
  static const Color orangeBrand850 = Color(0xFF703100);
  static const Color orangeBrand900 = Color(0xFF572600);
  static const Color orangeBrand950 = Color(0xFF371800);

  // ---------------------------------------------------------------------------
  // Yellow brand (used by app_theme + morningColor)
  // ---------------------------------------------------------------------------

  static const Color yellowBrand200 = Color(0xFFFCDCB3);
  static const Color yellowBrand400 = Color(0xFFF9B967);
  static const Color yellowBrand500 = Color(0xFFF7A841);
  static const Color yellowBrand600 = Color(0xFFDE973B);
  static const Color yellowBrand700 = Color(0xFFC68634);
  static const Color yellowBrand800 = Color(0xFFAD762E);
  static const Color yellowBrand850 = Color(0xFF946527);
  static const Color yellowBrand900 = Color(0xFF7C5421);
  static const Color yellowBrand950 = Color(0xFF35220A);

  // ---------------------------------------------------------------------------
  // Grey brand (used by app_theme + background, text, border, card, login)
  // ---------------------------------------------------------------------------

  static const Color greyBrand25 = Color(0xFFFFFFFF);
  static const Color greyBrand50 = Color(0xFFF3F3F3);
  static const Color greyBrand100 = Color(0xFFE7E7E7);
  static const Color greyBrand200 = Color(0xFFCFCFCF);
  static const Color greyBrand400 = Color(0xFFA0A0A0);
  static const Color greyBrand500 = Color(0xFF888888);
  static const Color greyBrand600 = Color(0xFF6D6D6D);
  static const Color greyBrand800 = Color(0xFF525252);
  static const Color greyBrand900 = Color(0xFF2D2D2D);

  // ---------------------------------------------------------------------------
  // UI blue (used by primary, lightBlue, eveningColor, gradients, googleBlue)
  // ---------------------------------------------------------------------------

  static const Color uiBlue50 = Color(0xFFCCEEFF);
  static const Color uiBlue500 = Color(0xFF00AAFF);
  static const Color uiBlue600 = Color(0xFF0099E6);

  // ---------------------------------------------------------------------------
  // UI green (used by app_theme success + priorityLow)
  // ---------------------------------------------------------------------------

  static const Color uiGreen200 = Color(0xFF8BD68F);
  static const Color uiGreen500 = Color(0xFF17AC1E);
  static const Color uiGreen600 = Color(0xFF159B1B);
  static const Color uiGreen700 = Color(0xFF107815);
  static const Color uiGreen800 = Color(0xFF0E6712);
  static const Color uiGreen850 = Color(0xFF0C560F);
  static const Color uiGreen900 = Color(0xFF073409);
  static const Color uiGreen950 = Color(0xFF011B02);

  // ---------------------------------------------------------------------------
  // UI red (used by app_theme)
  // ---------------------------------------------------------------------------

  static const Color uiRed200 = Color(0xFFE66C6D);
  static const Color uiRed400 = Color(0xFFDD3B3C);

  // ---------------------------------------------------------------------------
  // Semantic aliases (used across app)
  // ---------------------------------------------------------------------------

  static const Color primary = uiBlue600;
  static const Color background = greyBrand50;
  static const Color textPrimary = Color.fromARGB(255, 69, 65, 67);
  static const Color textSecondary = greyBrand400;
  static const Color border = greyBrand100;
  static const Color cardBackground = greyBrand50;
  static const Color lightBlue = uiBlue50;
  static const Color priorityLow = uiGreen500;
  static const Color priorityMedium = orangeBrand500;
  static const Color priorityHigh = redBrand500;
  static const Color morningColor = yellowBrand400;
  static const Color afternoonColor = orangeBrand400;
  static const Color eveningColor = uiBlue500;
  static const Color gradientIndigo = uiBlue500;
  static const Color gradientPurple = uiBlue600;
  static const Color gradientPurpleDark = Color.fromARGB(255, 77, 80, 81);
  static const Color loginCardBackground = white;
  static const Color loginTextDark = greyBrand900;
  static const Color loginTextGray = greyBrand600;
  static const Color loginTextLightGray = greyBrand500;
  static const Color loginButtonBackground = greyBrand50;
  static const Color loginButtonBorder = greyBrand200;
  static const Color loginButtonText = greyBrand800;
  static const Color loginLoadingIndicator = greyBrand800;
  static const Color googleBlue = uiBlue500;
  static const Color shadowBlack = black;

  static Color shadowBlackOpacity(double opacity) =>
      shadowBlack.withOpacity(opacity);
}
