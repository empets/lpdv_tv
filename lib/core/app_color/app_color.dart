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
    required this.canvas,
    required this.surface,
    required this.text,
    required this.muted,
    required this.border,
  });

  static const MyPalette light = MyPalette._(
    canvas: Color(0xFFFFFFFF),
    surface: MyColors.light,
    text: MyColors.text,
    muted: MyColors.primaryGray,
    border: MyColors.border,
  );

  static const MyPalette dark = MyPalette._(
    canvas: MyColors.primaryBlue,
    surface: MyColors.secondaryblue,
    text: MyColors.primaryWhite,
    muted: Color(0xFF9F9FA9),
    border: Color(0xFF1D4EAB),
  );

  /// Fond général des écrans.
  final Color canvas;

  /// Fond des cartes et groupes.
  final Color surface;

  /// Texte principal.
  final Color text;

  /// Texte secondaire.
  final Color muted;

  /// Bordures et séparateurs.
  final Color border;

  /// Palette du thème actif.
  static MyPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
