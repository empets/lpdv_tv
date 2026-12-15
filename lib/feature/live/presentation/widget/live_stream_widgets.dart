import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Carte du direct en cours : lecteur qui se fond dans le fond, badges,
/// titre, date et description.
class LiveActiveStreamCard extends StatelessWidget {
  const LiveActiveStreamCard({
    super.key,
    required this.player,
    required this.title,
    required this.startLabel,
    this.description,
    this.viewers,
  });

  final Widget player;
  final String title;
  final String startLabel;
  final String? description;
  final int? viewers;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final hasDescription = (description ?? '').trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24.r),
              ),
              child: player,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 56.h,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        palette.canvas.withValues(alpha: 0),
                        palette.canvas,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12.h,
              left: 12.w,
              child: Row(
                children: [
                  const LiveBadge(
                    label: 'EN DIRECT',
                    color: MyColors.primaryRed,
                    foreground: MyColors.primaryWhite,
                    leading: _PulseDot(),
                  ),
                  if (viewers != null) ...[
                    SizedBox(width: 8.w),
                    LiveBadge(
                      label: '$viewers',
                      color: Colors.black.withValues(alpha: 0.55),
                      foreground: MyColors.primaryWhite,
                      leading: Icon(
                        Icons.groups_rounded,
                        size: 14.r,
                        color: MyColors.primaryWhite,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.schedule_rounded,
                    size: 14.r,
                    color: MyColors.primaryOrange,
                  ),
                  SizedBox(width: 6.w),
                  Flexible(
                    child: Text(
                      startLabel,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (hasDescription) ...[
                SizedBox(height: 14.h),
                Text(
                  description!,
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Direct programmé : tuile calendrier (jour, mois) avec bascule de rappel.
class LiveUpcomingTile extends StatelessWidget {
  const LiveUpcomingTile({
    super.key,
    required this.title,
    required this.startLabel,
    required this.reminded,
    required this.onToggleReminder,
    this.date,
  });

  final String title;
  final String startLabel;
  final bool reminded;
  final VoidCallback onToggleReminder;

  /// Date locale de début ; sans date, une icône remplace la tuile.
  final DateTime? date;

  static const _months = [
    'JAN',
    'FÉV',
    'MAR',
    'AVR',
    'MAI',
    'JUN',
    'JUL',
    'AOÛ',
    'SEP',
    'OCT',
    'NOV',
    'DÉC',
  ];

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.fromLTRB(10.w, 10.h, 4.w, 10.h),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          _DateTile(date: date, months: _months),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  startLabel,
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: reminded ? 'Désactiver le rappel' : 'Activer le rappel',
            onPressed: onToggleReminder,
            icon: Icon(
              reminded
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_none_rounded,
              color: reminded ? MyColors.primaryOrange : palette.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({required this.date, required this.months});

  final DateTime? date;
  final List<String> months;

  @override
  Widget build(BuildContext context) {
    final value = date;
    return Container(
      width: 52.w,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [MyColors.secondaryblue, MyColors.primaryBlue],
        ),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: value == null
          ? Icon(Icons.event_rounded, size: 22.r, color: MyColors.primaryOrange)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${value.day}',
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    height: 1,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  months[value.month - 1],
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryWhite,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
    );
  }
}

/// Message d'état (vide, erreur) : pastille d'icône, texte, action optionnelle.
class LiveStateCard extends StatelessWidget {
  const LiveStateCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              color: MyColors.primaryOrange.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 28.r, color: MyColors.primaryOrange),
          ),
          SizedBox(height: 14.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: 6.h),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 16.h),
            FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(
                backgroundColor: MyColors.primaryOrange,
                foregroundColor: MyColors.primaryBlack,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: Text(
                actionLabel!,
                style: GoogleFonts.roboto(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Titre de section : barre d'accent, libellé, compteur optionnel.
class LiveSectionTitle extends StatelessWidget {
  const LiveSectionTitle({super.key, required this.title, this.count});

  final String title;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 18.h,
          decoration: BoxDecoration(
            color: MyColors.primaryOrange,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 10.w),
        Flexible(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
        if (count != null) ...[
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: MyColors.primaryOrange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '$count',
              style: GoogleFonts.roboto(
                color: MyColors.primaryOrange,
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Pastille de statut.
class LiveBadge extends StatelessWidget {
  const LiveBadge({
    super.key,
    required this.label,
    required this.color,
    required this.foreground,
    this.leading,
  });

  final String label;
  final Color color;
  final Color foreground;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, SizedBox(width: 6.w)],
          Text(
            label,
            style: GoogleFonts.roboto(
              color: foreground,
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _PulseDot extends StatelessWidget {
  const _PulseDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6.r,
      height: 6.r,
      decoration: const BoxDecoration(
        color: MyColors.primaryWhite,
        shape: BoxShape.circle,
      ),
    );
  }
}
