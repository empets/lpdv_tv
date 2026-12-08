import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Indicateur d'étapes : pastilles numérotées reliées par une ligne.
///
/// Les étapes avant [currentStep] sont validées (orange avec coche), l'étape
/// courante est orange pleine, les suivantes restent neutres.
class AppStepper extends StatelessWidget {
  const AppStepper({
    super.key,
    required this.labels,
    required this.currentStep,
  });

  final List<String> labels;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final circleSize = 28.r;
    final children = <Widget>[];

    for (var i = 0; i < labels.length; i++) {
      final isDone = i < currentStep;
      final isActive = i == currentStep;
      final isReached = isDone || isActive;

      children.add(
        SizedBox(
          width: 84.w,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: circleSize,
                height: circleSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isReached ? MyColors.primaryOrange : palette.surface,
                  border: Border.all(
                    color: isReached ? MyColors.primaryOrange : palette.border,
                  ),
                ),
                child: isDone
                    ? Icon(
                        Icons.check_rounded,
                        size: 16.sp,
                        color: MyColors.primaryBlack,
                      )
                    : Text(
                        '${i + 1}',
                        style: GoogleFonts.roboto(
                          color: isActive
                              ? MyColors.primaryBlack
                              : palette.muted,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
              SizedBox(height: 8.h),
              Text(
                labels[i],
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: isReached ? palette.text : palette.muted,
                  fontSize: 11.sp,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );

      if (i < labels.length - 1) {
        children.add(
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: circleSize / 2 - 1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 2.h,
                color: i < currentStep
                    ? MyColors.primaryOrange
                    : palette.border,
              ),
            ),
          ),
        );
      }
    }

    return Row(children: children);
  }
}
