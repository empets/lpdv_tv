import 'package:flutter/material.dart';

class MyColors {
  MyColors._();
  static const Color primaryBlue = Color(0xFF0C2354);
  static const Color secondaryblue = Color(0xFF163B83);
  static const Color primaryOrange = Color(0xFFFF892E);
  static const Color primaryGray = Color(0xFF71717B);
  static const Color primaryWhite = Color(0xFFFAFAFA);
  static const Color primaryBlack = Color(0xFF000000);
  static const Color text = Color(0xFF09090B);
  static const Color textSecondary = Color(0xFF71717B);
  static const Color border = Color(0xFFEBEBEE);
  static const Color success = Color(0xFF00C758);
  static const Color primaryRed = Color(0xFFE40014);
  static const Color warning = Color(0xFFEDB200);
  static const Color info = Color(0xFF00A5EF);
  static const Color light = Color(0xFFFAFAFA);
  static const Color dark = Color(0xFF27272A);
}

/// Couleurs de l'interface résolues selon le thème actif (clair ou sombre).
///
/// Les marques (orange, bleu) restent identiques dans les deux thèmes ;
/// seuls les fonds, textes et bordures changent.
class MyPalette {
  const MyPalette._({
    required this.brightness,
    required this.canvas,
    required this.surface,
    required this.surfaceAlt,
    required this.text,
    required this.muted,
    required this.border,
    required this.divider,
    required this.shadow,
  });

  static const MyPalette light = MyPalette._(
    brightness: Brightness.light,
    canvas: Color(0xFFFFFFFF),
    surface: MyColors.light,
    surfaceAlt: Color(0xFFF9FAFB),
    text: MyColors.text,
    muted: MyColors.primaryGray,
    border: MyColors.border,
    divider: MyColors.border,
    shadow: Color(0x14000000),
  );

  static const MyPalette dark = MyPalette._(
    brightness: Brightness.dark,
    canvas: Color(0xFF0B0B0F),
    surface: Color(0xFF18181B),
    surfaceAlt: Color(0xFF222226),
    text: MyColors.primaryWhite,
    muted: Color(0xFFA1A1AA),
    border: Color(0xFF2E2E36),
    divider: Color(0x1FFFFFFF),
    shadow: Colors.transparent,
  );

  /// Luminosité du thème associé.
  final Brightness brightness;

  /// Fond général des écrans.
  final Color canvas;

  /// Fond des cartes et groupes.
  final Color surface;

  /// Fond des champs de saisie et sous-sections.
  final Color surfaceAlt;

  /// Texte principal.
  final Color text;

  /// Texte secondaire.
  final Color muted;

  /// Bordures et séparateurs.
  final Color border;

  /// Séparateurs et lignes de liste.
  final Color divider;

  /// Ombre portée des cartes.
  final Color shadow;

  /// Indique si la palette est sombre.
  bool get isDark => brightness == Brightness.dark;

  /// Palette du thème actif.
  static MyPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
