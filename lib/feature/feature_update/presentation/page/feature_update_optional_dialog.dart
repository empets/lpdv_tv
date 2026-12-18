import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

/// Dialog dismissable d'une nouvelle fonctionnalité non requise.
class FeatureUpdateOptionalDialog extends StatelessWidget {
  const FeatureUpdateOptionalDialog({super.key, required this.update});

  final FeatureUpdate update;

  /// Affiche le dialog ; se termine dès que l'utilisateur le ferme.
  static Future<void> show(BuildContext context, FeatureUpdate update) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => FeatureUpdateOptionalDialog(update: update),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return AlertDialog(
      title: Text(
        update.title,
        style: TextStyle(color: palette.text, fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Text(
          update.description,
          style: TextStyle(color: palette.muted, fontSize: 14.sp, height: 1.4),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Plus tard'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Découvrir'),
        ),
      ],
    );
  }
}
