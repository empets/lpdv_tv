import 'package:flutter/material.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:shimmer/shimmer.dart';

/// Enveloppe un squelette avec le shimmer cohérent de l'application.
class ShimmerSkeleton extends StatelessWidget {
  const ShimmerSkeleton({
    super.key,
    required this.child,
    this.period = const Duration(milliseconds: 1400),
  });

  final Widget child;
  final Duration period;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final baseColor = palette.isDark
        ? palette.surfaceAlt
        : const Color(0xFFE7E7EC);
    final highlightColor = palette.isDark
        ? const Color(0xFF34343D)
        : palette.canvas;

    return Semantics(
      label: 'Chargement du contenu',
      container: true,
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        period: period,
        child: child,
      ),
    );
  }
}

/// Bloc plein utilisé comme forme de squelette sous un [ShimmerSkeleton].
class ShimmerBlock extends StatelessWidget {
  const ShimmerBlock({
    super.key,
    this.width,
    this.height,
    this.borderRadius = 8,
    this.shape = BoxShape.rectangle,
    this.margin,
  });

  final double? width;
  final double? height;
  final double borderRadius;
  final BoxShape shape;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: shape,
        borderRadius: shape == BoxShape.circle
            ? null
            : BorderRadius.circular(borderRadius),
      ),
    );
  }
}

/// Placeholder d'image réseau pendant son chargement.
class ShimmerImagePlaceholder extends StatelessWidget {
  const ShimmerImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShimmerSkeleton(
      child: ShimmerBlock(
        width: double.infinity,
        height: double.infinity,
        borderRadius: 0,
      ),
    );
  }
}
