import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

String intervenantRoleLabel(Intervenant intervenant) {
  final roles = (intervenant.roles ?? const [])
      .map((role) {
        switch (role.trim().toLowerCase()) {
          case 'orateur':
            return 'Orateur';
          case 'animateur':
            return 'Animateur';
          default:
            return role.trim();
        }
      })
      .where((role) => role.isNotEmpty)
      .toList();
  return roles.join(' · ');
}

String intervenantSubtitle(Intervenant intervenant) {
  final parts = <String>[
    (intervenant.title ?? '').trim(),
    intervenantRoleLabel(intervenant),
  ].where((part) => part.isNotEmpty).toList();
  return parts.join(' · ');
}

String intervenantInitials(String name) {
  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}

/// Carte d'un intervenant dans la section « Nos intervenants ».
class IntervenantCard extends StatelessWidget {
  const IntervenantCard({
    super.key,
    required this.intervenant,
    this.onTap,
  });

  final Intervenant intervenant;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final subtitle = intervenantSubtitle(intervenant);
    final count = intervenant.contentsCount ?? 0;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: SizedBox(
          width: 112.w,
          child: Column(
            children: [
              Container(
                width: 84.r,
                height: 84.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: MyColors.primaryOrange.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: IntervenantAvatar(
                    url: intervenant.photoUrl,
                    name: intervenant.name,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                intervenant.name.trim(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                SizedBox(height: 3.h),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
              if (count > 0) ...[
                SizedBox(height: 3.h),
                Text(
                  count > 1 ? '$count enseignements' : '$count enseignement',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Photo d'un intervenant avec initiales en repli si l'image est absente.
class IntervenantAvatar extends StatelessWidget {
  const IntervenantAvatar({super.key, this.url, this.name = ''});

  final String? url;
  final String name;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final fallback = ColoredBox(
      color: MyColors.primaryOrange.withValues(alpha: 0.16),
      child: Center(
        child: Text(
          intervenantInitials(name),
          style: GoogleFonts.roboto(
            color: MyColors.primaryOrange,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
    final value = url?.trim();
    if (value == null || value.isEmpty) return fallback;
    return Image.network(
      value,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _placeholder(palette),
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  Widget _placeholder(MyPalette palette) =>
      ColoredBox(color: palette.border);
}
