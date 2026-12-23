import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/verse_of_the_day_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';

class VerseOfTheDaySection extends StatelessWidget {
  const VerseOfTheDaySection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocBuilder<VerseOfTheDayBloc, ApiState<BibleVerse?>>(
      builder: (context, state) {
        if (state is! SuccessState<BibleVerse?>) {
          return const SizedBox.shrink();
        }
        final verse = state.data;
        if (verse == null || verse.text.trim().isEmpty) {
          return const SizedBox.shrink();
        }
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(17.r),
            border: Border.all(color: palette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Verset du jour',
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                verse.reference,
                style: GoogleFonts.roboto(
                  color: MyColors.primaryOrange,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                verse.text,
                style: GoogleFonts.roboto(
                  color: palette.muted,
                  fontSize: 13.sp,
                  height: 1.4,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => BibleReaderScreen(
                          translation: verse.translationCode.isEmpty
                              ? null
                              : verse.translationCode,
                        ),
                      ),
                    );
                  },
                  child: const Text('Lire la Bible'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
