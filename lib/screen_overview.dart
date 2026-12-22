import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/live/live_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/page/home_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  late int _currentIndex = 0;
  final ValueNotifier<int> _homeRefresh = ValueNotifier<int>(0);
  final ValueNotifier<int> _liveRefresh = ValueNotifier<int>(0);
  final ValueNotifier<int> _accountRefresh = ValueNotifier<int>(0);

  @override
  void dispose() {
    _homeRefresh.dispose();
    _liveRefresh.dispose();
    _accountRefresh.dispose();
    super.dispose();
  }

  Future<void> _refreshActiveTab() async {
    final notifier = switch (_currentIndex) {
      1 => _liveRefresh,
      2 => _accountRefresh,
      _ => _homeRefresh,
    };
    notifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: Color(0xFFF4F5F7),
      // appBar: AppBar(backgroundColor: palette.canvas, elevation: 0),
      body: RefreshIndicator(
        onRefresh: _refreshActiveTab,
        color: MyColors.primaryOrange,
        child: IndexedStack(
          index: _currentIndex,
          children: [
            HomeScreen(refreshTrigger: _homeRefresh),
            LiveSreen(
              isActive: _currentIndex == 1,
              refreshTrigger: _liveRefresh,
            ),
            ParametresScreen(refreshTrigger: _accountRefresh),
          ],
        ),
      ),
      bottomNavigationBar:
          BottomNavigationBar(
                backgroundColor: palette.canvas,
                selectedItemColor: MyColors.primaryOrange,
                unselectedItemColor: palette.muted,
                elevation: 0,
                selectedLabelStyle: GoogleFonts.roboto(
                  color: MyColors.primaryOrange,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: GoogleFonts.roboto(
                  color: palette.muted,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
                items: [
                  BottomNavigationBarItem(
                    backgroundColor: palette.canvas,
                    icon: SvgPicture.asset(
                      assets.images.navigator.iconHome03.path,
                      height: 17.h,
                      colorFilter: ColorFilter.mode(
                        _currentIndex == 0
                            ? MyColors.primaryOrange
                            : palette.muted,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    backgroundColor: palette.canvas,
                    icon: SvgPicture.asset(
                      assets.images.navigator.iconLiveStreaming.path,
                      height: 17.h,
                      colorFilter: ColorFilter.mode(
                        _currentIndex == 1
                            ? MyColors.primaryOrange
                            : palette.muted,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: 'En direct',
                  ),

                  BottomNavigationBarItem(
                    backgroundColor: palette.canvas,
                    icon: SvgPicture.asset(
                      assets.images.navigator.iconUser.path,
                      height: 17.h,
                      colorFilter: ColorFilter.mode(
                        _currentIndex == 2
                            ? MyColors.primaryOrange
                            : palette.muted,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: 'Compte',
                  ),
                ],

                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              )
              .animate(delay: 350.ms)
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2, end: 0),
    );
  }
}
