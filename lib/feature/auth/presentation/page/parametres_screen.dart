import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/notification/presentation/page/notification_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:lpdv_tv/feature/profile/presentation/page/change_password_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/page/edit_profile_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ParametresScreen extends StatelessWidget {
  const ParametresScreen({super.key});

  static const String _websiteUrl = 'https://www.laparoledevie.tv/home';
  static final Uri _contactPhoneUri = Uri(
    scheme: 'tel',
    path: '+2250709184609',
  );

  Future<void> lancerAppel(String numero) async {
    final uri = _contactPhoneUri;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Impossible de lancer l\'appel';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileSettingsBloc>(
          create: (_) =>
              getIt<ProfileSettingsBloc>()
                ..add(const ProfileSettingsLoadRequested()),
        ),
        BlocProvider<LogoutBloc>(create: (_) => getIt<LogoutBloc>()),
      ],
      child: const _ParametresView(),
    );
  }
}

class _ParametresView extends StatelessWidget {
  const _ParametresView();

  void _openWebsite(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const _WebsiteScreen()));
  }

  Future<void> _openEditProfile(BuildContext context) async {
    final saved = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const EditProfileScreen()));
    if (saved == true && context.mounted) {
      context.read<ProfileSettingsBloc>().add(
        const ProfileSettingsLoadRequested(),
      );
      AppAlert.showSuccess(
        context,
        'Profil mis à jour avec succès.',
        showOnTop: true,
      );
    }
  }

  Future<void> _contactSupport(BuildContext context) async {
    await _launch(
      context,
      ParametresScreen._contactPhoneUri,
      "Impossible de lancer l'appel téléphonique.",
    );
  }

  Future<void> _launch(
    BuildContext context,
    Uri uri,
    String errorMessage,
  ) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        AppAlert.showError(context, errorMessage, showOnTop: true);
      }
    } catch (_) {
      if (context.mounted) {
        AppAlert.showError(context, errorMessage, showOnTop: true);
      }
    }
  }

  void _logout(BuildContext context) {
    context.read<LogoutBloc>().add(const LogoutRequested());
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<LogoutBloc, LogoutState>(
      listener: (context, state) {
        if (state.loggedOut) {
          // La racine bascule sur LoginScreen via l'état de session.
          SessionScope.maybeOf(context)?.onLogoutSuccess();
          return;
        }
        if (state.error != null) {
          AppAlert.showError(context, state.error!, showOnTop: true);
          context.read<LogoutBloc>().add(const LogoutFeedbackConsumed());
        }
      },
      child: Scaffold(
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
                    // Container(
                    //   width: 44.w,
                    //   height: 44.w,
                    //   decoration: BoxDecoration(
                    //     color: palette.surface,
                    //     shape: BoxShape.circle,
                    //     border: Border.all(color: palette.border),
                    //   ),
                    //   child: Material(
                    //     color: Colors.transparent,
                    //     shape: const CircleBorder(),
                    //     clipBehavior: Clip.antiAlias,
                    //     child: InkWell(
                    //       onTap: () {},
                    //       child: Icon(
                    //         Icons.more_horiz,
                    //         color: palette.text,
                    //         size: 24.sp,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Carte d'entête : avatar, nom, email, bouton modifier
              _ProfileHeader(onEdit: () => _openEditProfile(context)),

              SizedBox(height: 20.h),

              // Liste des options
              Expanded(
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    _SettingsGroup(
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconNotification01.path,
                          title: 'Notifications',
                          onTap: () => Navigator.of(context).push<void>(
                            MaterialPageRoute<void>(
                              builder: (_) => const NotificationScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    _SettingsGroup(
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconAccessUnlock02.path,
                          title: 'Changer le mot de passe',
                          onTap: () async {
                            final changed = await Navigator.of(context)
                                .push<bool>(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const ChangePasswordScreen(),
                                  ),
                                );
                            if (changed == true && context.mounted) {
                              AppAlert.showSuccess(
                                context,
                                'Mot de passe modifié avec succès.',
                                showOnTop: true,
                              );
                            }
                          },
                        ),
                        _SettingsTile(
                          icon: assets.images.navigator.iconContactSupport.path,
                          title: 'Nous contacter',
                          onTap: () async =>
                              await FlutterPhoneDirectCaller.callNumber(
                                '+2250709184609',
                              ),
                        ),
                        _SettingsTile(
                          icon:
                              assets.images.navigator.iconsInternetSearch.path,
                          title: 'Site web',
                          onTap: () => _openWebsite(context),
                        ),
                      ],
                    ),
                    _SettingsGroup(
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconLogout04.path,
                          title: 'Se déconnecter',
                          iconColor: Colors.red,
                          titleColor: Colors.red,
                          onTap: () => _logout(context),
                        ),
                      ],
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

/// Écran intégré affichant le site web dans l'application.
class _WebsiteScreen extends StatefulWidget {
  const _WebsiteScreen();

  @override
  State<_WebsiteScreen> createState() => _WebsiteScreenState();
}

class _WebsiteScreenState extends State<_WebsiteScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) {
              setState(() => _isLoading = false);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(ParametresScreen._websiteUrl));
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      appBar: AppBar(
        backgroundColor: palette.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: palette.text),
        title: Text(
          'Site web',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        automaticallyImplyLeading: false,
        leading: AppBackNavigator(),
      ),

      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            Center(
              child: CircularProgressIndicator(color: MyColors.primaryOrange),
            ),
        ],
      ),
    );
  }
}

class AppBackNavigator extends StatelessWidget {
  const AppBackNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        padding: EdgeInsets.all(17.w),
        child: SvgPicture.asset(
          assets.images.navigator.arrowBack.path,
          height: 20.w,
          width: 20.w,
        ),
      ),
    );
  }
}

/// Carte d'entête : avatar, nom, email et bouton modifier.
class _ProfileHeader extends StatelessWidget {
  final VoidCallback onEdit;

  const _ProfileHeader({required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocBuilder<ProfileSettingsBloc, ProfileSettingsState>(
      builder: (context, state) {
        final profile = state.profile;
        final avatarUrl = profile?.avatarUrl?.trim();
        final name = profile?.name ?? (state.isLoading ? 'Chargement…' : '');
        final email = profile?.email ?? '';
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
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: SizedBox(
                  width: 68.w,
                  height: 68.w,
                  child: avatarUrl != null && avatarUrl.isNotEmpty
                      ? Image.network(
                          avatarUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Image.asset(
                            assets.images.image.path,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          padding: EdgeInsets.all(8.h),
                          decoration: BoxDecoration(
                            color: palette.border,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              name.isNotEmpty ? name[0].toUpperCase() : '?',
                              style: GoogleFonts.roboto(
                                color: palette.text,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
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
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                onPressed: onEdit,
                icon: Icon(
                  Icons.edit_rounded,
                  color: palette.text,
                  size: 24.sp,
                ),
                constraints: BoxConstraints.tight(Size(40.w, 40.w)),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Groupe de tuiles de réglage dans une même carte.
class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: children),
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
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: SvgPicture.asset(
        icon,
        width: 24.w,
        height: 24.w,
        colorFilter: ColorFilter.mode(
          iconColor ?? palette.text,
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
      trailing: Icon(Icons.chevron_right, color: palette.muted, size: 24.sp),
      onTap: onTap,
    );
  }
}
