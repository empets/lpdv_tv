import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ParametresScreen extends StatelessWidget {
  const ParametresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      body: SafeArea(
        child: Column(
          children: [
            // Barre supérieure : titre "Profil" + menu
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
              child: Row(
                children: [
                  Text(
                    'Profil',
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.more_vert, color: palette.muted),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Carte d'entête : avatar, nom, email, bouton modifier
            _ProfileHeader(),

            SizedBox(height: 24.h),

            // Liste des options
            Expanded(
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  _SettingsTile(
                    icon: assets.images.navigator.iconNotification01.path,
                    title: 'Notifications',
                    onTap: () {},
                  ),
                  _SettingsTile(
                    icon: assets.images.navigator.iconAccessUnlock02.path,
                    title: 'Changer le mot de passe',
                    onTap: () {},
                  ),
                  _SettingsTile(
                    icon: assets.images.navigator.iconContactSupport.path,
                    title: 'Nous contacter',
                    onTap: () {},
                  ),
                  _SettingsTile(
                    icon: assets.images.navigator.iconsInternetSearch.path,
                    title: 'Site web',
                    onTap: () {},
                  ),
                  SizedBox(height: 24.h),
                  _SettingsTile(
                    icon: assets.images.navigator.iconLogout04.path,
                    title: 'Se déconnecter',
                    iconColor: Colors.red,
                    titleColor: Colors.red,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Carte d'entête : avatar, nom, email et bouton modifier.
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: [
          // Avatar depuis l'asset image.png
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: SizedBox(
              width: 68.w,
              height: 68.w,
              child: Image.asset(
                assets.images.image.path,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'emmm',
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'emmanuel@gmail.com',
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit_rounded, color: palette.muted, size: 24.sp),
            constraints: BoxConstraints.tight(Size(40.w, 40.w)),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

/// Tuile de réglage : icône, titre, flèche à droite.
class _SettingsTile extends StatelessWidget {
  final String icon;
  final String title;
  final Color? iconColor;
  final Color? titleColor;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.iconColor,
    this.titleColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        leading: SvgPicture.asset(
          icon,
          width: 24.w,
          height: 24.w,
          colorFilter: ColorFilter.mode(
            iconColor ?? palette.muted,
            BlendMode.srcIn,
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.roboto(
            color: titleColor ?? palette.text,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: palette.muted,
          size: 24.sp,
        ),
        onTap: onTap,
      ),
    );
  }
}
