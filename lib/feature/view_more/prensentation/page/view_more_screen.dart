import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/page/home_screen.dart';
import 'package:lpdv_tv/feature/live/live_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ViewMoreScreen extends StatefulWidget {
  const ViewMoreScreen({super.key});

  @override
  State<ViewMoreScreen> createState() => _ViewMoreScreenState();
}

class _ViewMoreScreenState extends State<ViewMoreScreen> {
  List<Map<String, dynamic>> _getRecentSearches() => [
    {
      'title': 'En direct',
      'subTitle': 'Directs et chat en ligne',
      'icon': assets.images.iconLiving.iconLiving.path,
      'page': const LiveSreen(isActive: true),
    },
    {
      'title': 'Émissions',
      'subTitle': 'Tous nos programmes',
      'icon': assets.images.iconPlus.iconPlayeVideo.path,
    },
    {
      'title': 'Concerts & Événements',
      'subTitle': 'Agenda et billetterie',
      'icon': assets.images.iconPlus.iconCalendar.path,
    },
    {
      'title': 'Librairie',
      'subTitle': 'Livres, CD, DVD',
      'icon': assets.images.iconPlus.iconLibrayrie.path,
    },
    {
      'title': 'Intervenants',
      'subTitle': 'Nos pasteurs et enseignants',
      'icon': assets.images.iconPlus.iconIntervenant.path,
    },
    {
      'title': 'Églises',
      'subTitle': 'Trouver une église',
      'icon': assets.images.iconPlus.iconChurch.path,
    },
    {
      'title': 'Faire un don',
      'subTitle': 'Soutenir la mission',
      'icon': assets.images.iconPlus.iconGift.path,
    },
    {
      'title': 'Demande de prière',
      'subTitle': 'Nous confier vos besoins',
      'icon': assets.images.iconPlus.iconDemandePriere.path,
    },
    {
      'title': 'Devenir partenaire',
      'subTitle': 'S\'engager avec nous',
      'icon': assets.images.iconPlus.iconPartenaire.path,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      appBar: AppBar(
        backgroundColor: palette.canvas,
        elevation: 0,
        leading: AppBackNavigator(),
      ),
      body: SafeArea(
        top: true,
        bottom: true,
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomeAppHeader(isHomeScreen: false),

              SizedBox(height: 20.h),

              ...List.generate(_getRecentSearches().length, (index) {
                final item = _getRecentSearches()[index];
                final page = item['page'] as Widget?;
                return GestureDetector(
                  onTap: page == null
                      ? null
                      : () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => page),
                        ),
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 5.h,
                    ),
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: palette.surface,
                      borderRadius: BorderRadius.circular(17.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(15.w),
                              decoration: BoxDecoration(
                                color: MyColors.secondaryblue,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: (item['icon'] as String).endsWith('.svg')
                                  ? SvgPicture.asset(item['icon'] as String)
                                  : Image.asset(item['icon'] as String),
                            ),
                            SizedBox(width: 15.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: GoogleFonts.roboto(
                                    color: palette.text,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  item['subTitle'] as String,
                                  style: GoogleFonts.roboto(
                                    color: palette.muted,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 18.w,
                          color: palette.muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                );
              }),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(17.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(15.w),
                          decoration: BoxDecoration(
                            color: MyColors.secondaryblue,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: SvgPicture.asset(
                            assets.images.iconPlus.iconCalendar.path,
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "L'Évangile au cœur de chaqu",
                              style: GoogleFonts.roboto(
                                color: palette.text,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              "Prédications · Enseignements",
                              style: GoogleFonts.roboto(
                                color: palette.muted,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18.w,
                      color: palette.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
