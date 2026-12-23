import 'package:flutter/foundation.dart';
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
import 'package:lpdv_tv/core/refresh/refresh_trigger_listener.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:lpdv_tv/core/theme/theme_scope.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/notification/presentation/page/notification_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:lpdv_tv/feature/profile/presentation/page/change_password_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/page/edit_profile_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ParametresScreen extends StatelessWidget {
  const ParametresScreen({super.key, this.refreshTrigger});

  final ValueListenable<int>? refreshTrigger;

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
      child: RefreshTriggerListener(
        trigger: refreshTrigger,
        onRefresh: (context) {
          context.read<ProfileSettingsBloc>().add(
            const ProfileSettingsLoadRequested(),
          );
        },
        child: const _ParametresView(),
      ),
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

  Future<void> _openThemePicker(
    BuildContext context,
    ThemeController? controller,
  ) async {
    if (controller == null) return;
    final selected = await showModalBottomSheet<ThemeMode>(
      context: context,
      backgroundColor: MyPalette.of(context).surface,
      showDragHandle: true,
      builder: (_) => _ThemeModeSheet(currentMode: controller.themeMode),
    );
    if (selected != null) {
      await controller.setThemeMode(selected);
    }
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
    final themeController = ThemeScope.maybeOf(context);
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
              // En-tête de la page
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 6.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mon compte',
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'Gérez votre profil et vos préférences',
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Carte d'entête : avatar, nom, email, bouton modifier
              _ProfileHeader(onEdit: () => _openEditProfile(context)),

              SizedBox(height: 14.h),

              // Liste des options
              Expanded(
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                  children: [
                    _SettingsSection(
                      title: 'Préférences',
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconNotification01.path,
                          title: 'Notifications',
                          subtitle: 'Alertes et nouveautés',
                          onTap: () => Navigator.of(context).push<void>(
                            MaterialPageRoute<void>(
                              builder: (_) => const NotificationScreen(),
                            ),
                          ),
                        ),
                        _SettingsTile(
                          materialIcon: Icons.brightness_6_rounded,
                          title: 'Thème',
                          subtitle: _themeModeLabel(
                            themeController?.themeMode ?? ThemeMode.system,
                          ),
                          onTap: () =>
                              _openThemePicker(context, themeController),
                        ),
                      ],
                    ),
                    _SettingsSection(
                      title: 'Sécurité & support',
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconAccessUnlock02.path,
                          title: 'Changer le mot de passe',
                          subtitle: 'Sécurité du compte',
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
                          subtitle: '+225 07 09 18 46 09',
                          onTap: () async =>
                              await FlutterPhoneDirectCaller.callNumber(
                                '+2250709184609',
                              ),
                        ),
                        _SettingsTile(
                          icon:
                              assets.images.navigator.iconsInternetSearch.path,
                          title: 'Site web',
                          subtitle: 'www.laparoledevie.tv',
                          onTap: () => _openWebsite(context),
                        ),
                      ],
                    ),
                    _SettingsSection(
                      title: 'Session',
                      children: [
                        _SettingsTile(
                          icon: assets.images.navigator.iconLogout04.path,
                          title: 'Se déconnecter',
                          subtitle: 'Fermer votre session',
                          iconColor: Colors.red,
                          titleColor: Colors.red,
                          chevronColor: Colors.red,
                          tileBackgroundColor: Colors.red.withValues(
                            alpha: 0.06,
                          ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        padding: EdgeInsets.all(17.w),
        child: SvgPicture.asset(
          assets.images.navigator.arrowBack.path,
          height: 20.w,
          width: 20.w,
          colorFilter: ColorFilter.mode(
            isDark ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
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
        final hasAvatar = avatarUrl != null && avatarUrl.isNotEmpty;
        final initial = profile != null && name.trim().isNotEmpty
            ? name.trim()[0].toUpperCase()
            : 'LP';
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: palette.border),
            boxShadow: [
              BoxShadow(
                color: palette.shadow,
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 76.r,
                height: 76.r,
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: MyColors.primaryOrange.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: hasAvatar
                      ? Image.network(
                          avatarUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Image.asset(
                            assets.images.image.path,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          decoration: BoxDecoration(
                            color: MyColors.primaryOrange.withValues(
                              alpha: 0.12,
                            ),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            initial,
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryOrange,
                              fontSize: 26.sp,
                              fontWeight: FontWeight.w800,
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
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Tooltip(
                message: 'Modifier le profil',
                child: Semantics(
                  button: true,
                  label: 'Modifier le profil',
                  child: TextButton.icon(
                    onPressed: onEdit,
                    icon: Icon(
                      Icons.edit_rounded,
                      size: 14.r,
                      color: MyColors.primaryOrange,
                    ),
                    label: Text(
                      'Modifier',
                      style: GoogleFonts.roboto(
                        color: MyColors.primaryOrange,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: MyColors.primaryOrange.withValues(
                        alpha: 0.12,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      minimumSize: Size(0, 32.h),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Section de réglages : titre + carte groupée.
class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 6.w, bottom: 6.h),
            child: Text(
              title.toUpperCase(),
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          _SettingsGroup(children: children),
        ],
      ),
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
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: palette.border),
        boxShadow: [
          BoxShadow(
            color: palette.shadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            for (var index = 0; index < children.length; index++) ...[
              children[index],
              if (index < children.length - 1)
                Divider(height: 1, indent: 72.w, color: palette.border),
            ],
          ],
        ),
      ),
    );
  }
}

String _themeModeLabel(ThemeMode mode) {
  return switch (mode) {
    ThemeMode.system => 'Système',
    ThemeMode.light => 'Clair',
    ThemeMode.dark => 'Sombre',
  };
}

class _ThemeModeSheet extends StatelessWidget {
  const _ThemeModeSheet({required this.currentMode});

  final ThemeMode currentMode;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12.w, 0, 12.w, 8.h),
              child: Text(
                "Thème de l'application",
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            for (final mode in [
              ThemeMode.system,
              ThemeMode.light,
              ThemeMode.dark,
            ])
              RadioListTile<ThemeMode>(
                value: mode,
                groupValue: currentMode,
                onChanged: (value) {
                  if (value != null) {
                    Navigator.of(context).pop(value);
                  }
                },
                title: Text(
                  _themeModeLabel(mode),
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                activeColor: MyColors.primaryOrange,
                controlAffinity: ListTileControlAffinity.trailing,
              ),
          ],
        ),
      ),
    );
  }
}

/// Tuile de réglage : pastille icône, titre/sous-titre, chevron.
class _SettingsTile extends StatelessWidget {
  final String? icon;
  final IconData? materialIcon;
  final String title;
  final String? subtitle;
  final Color? iconColor;
  final Color? titleColor;
  final Color? chevronColor;
  final Color? tileBackgroundColor;
  final VoidCallback onTap;

  const _SettingsTile({
    this.icon,
    this.materialIcon,
    required this.title,
    this.subtitle,
    this.iconColor,
    this.titleColor,
    this.chevronColor,
    this.tileBackgroundColor,
    required this.onTap,
  }) : assert(icon != null || materialIcon != null);

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final effectiveIconColor = iconColor ?? MyColors.primaryOrange;
    final effectiveTitleColor = titleColor ?? palette.text;
    final effectiveChevronColor = chevronColor ?? palette.muted;
    return Material(
      color: tileBackgroundColor ?? Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                padding: EdgeInsets.all(9.r),
                decoration: BoxDecoration(
                  color: effectiveIconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: materialIcon != null
                    ? Icon(materialIcon, color: effectiveIconColor, size: 20.r)
                    : SvgPicture.asset(
                        icon!,
                        colorFilter: ColorFilter.mode(
                          effectiveIconColor,
                          BlendMode.srcIn,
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
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: effectiveTitleColor,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
                      SizedBox(height: 2.h),
                      Text(
                        subtitle!.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.chevron_right_rounded,
                color: effectiveChevronColor,
                size: 22.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
