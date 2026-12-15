import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/change_password_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/get_my_profile_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/update_profile_usecase.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';

class ParametresScreen extends StatelessWidget {
  const ParametresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileSettingsBloc(
        getMyProfileUsecase: getIt<GetMyProfileUsecase>(),
        updateProfileUsecase: getIt<UpdateProfileUsecase>(),
        changePasswordUsecase: getIt<ChangePasswordUsecase>(),
      )..add(const ProfileSettingsLoadRequested()),
      child: const _ProfileSettingsView(),
    );
  }
}

enum _SettingsMode { view, edit, password }

class _ProfileSettingsView extends StatefulWidget {
  const _ProfileSettingsView();

  @override
  State<_ProfileSettingsView> createState() => _ProfileSettingsViewState();
}

class _ProfileSettingsViewState extends State<_ProfileSettingsView> {
  _SettingsMode _mode = _SettingsMode.view;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocConsumer<ProfileSettingsBloc, ProfileSettingsState>(
      listener: (context, state) {
        final bloc = context.read<ProfileSettingsBloc>();
        if (state.saveSuccess) {
          AppAlert.showSuccess(
            context,
            'Profil mis à jour.',
            showOnTop: true,
          );
          if (mounted && _mode != _SettingsMode.view) {
            setState(() => _mode = _SettingsMode.view);
          }
          bloc.add(const ProfileSettingsSaveFeedbackConsumed());
        } else if (state.saveError != null) {
          AppAlert.showError(context, state.saveError!, showOnTop: true);
          bloc.add(const ProfileSettingsSaveFeedbackConsumed());
        } else if (state.passwordChanged) {
          AppAlert.showSuccess(
            context,
            'Mot de passe modifié.',
            showOnTop: true,
          );
          if (mounted && _mode != _SettingsMode.view) {
            setState(() => _mode = _SettingsMode.view);
          }
          bloc.add(const ProfileSettingsPasswordFeedbackConsumed());
        } else if (state.passwordError != null) {
          AppAlert.showError(context, state.passwordError!, showOnTop: true);
          bloc.add(const ProfileSettingsPasswordFeedbackConsumed());
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: palette.canvas,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'Paramètres',
              style: GoogleFonts.roboto(
                color: palette.text,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            actions: [
              if (_mode == _SettingsMode.view)
                IconButton(
                  onPressed: state.isLoading
                      ? null
                      : () => context.read<ProfileSettingsBloc>().add(
                          const ProfileSettingsLoadRequested(),
                        ),
                  icon: Icon(Icons.refresh_rounded, color: palette.text),
                  tooltip: 'Actualiser',
                ),
            ],
          ),
          body: SafeArea(
            child: switch (_mode) {
              _SettingsMode.view => _buildView(context, state),
              _SettingsMode.edit => _buildEdit(context, state),
              _SettingsMode.password => _buildPassword(context, state),
            },
          ),
        );
      },
    );
  }

  Widget _buildView(BuildContext context, ProfileSettingsState state) {
    final palette = MyPalette.of(context);
    if (state.isLoading && state.profile == null) {
      return const Center(
        child: CircularProgressIndicator(color: MyColors.primaryOrange),
      );
    }

    final profile = state.profile;
    if (profile == null) {
      return _ProfileLoadError(
        message: state.loadError ?? 'Impossible de charger le profil.',
        onRetry: () => context.read<ProfileSettingsBloc>().add(
          const ProfileSettingsLoadRequested(),
        ),
      );
    }

    return RefreshIndicator(
      color: MyColors.primaryOrange,
      onRefresh: () async {
        context.read<ProfileSettingsBloc>().add(
          const ProfileSettingsLoadRequested(),
        );
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 32.h),
        children: [
          if (state.isLoading) ...[
            LinearProgressIndicator(
              minHeight: 2,
              color: MyColors.primaryOrange,
              backgroundColor: palette.border,
            ),
            SizedBox(height: 12.h),
          ],
          _ProfileHeaderCard(profile: profile),
          SizedBox(height: 20.h),
          Text(
            'Informations du compte',
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10.h),
          _ProfileInfoCard(profile: profile),
          SizedBox(height: 24.h),
          SizedBox(
            height: 52.h,
            child: FilledButton.icon(
              onPressed: () => setState(() => _mode = _SettingsMode.edit),
              style: FilledButton.styleFrom(
                backgroundColor: MyColors.primaryOrange,
                foregroundColor: MyColors.primaryBlack,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
                textStyle: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: Icon(Icons.edit_rounded, size: 20.sp),
              label: const Text('Modifier le profil'),
            ),
          ),
          SizedBox(height: 12.h),
          SizedBox(
            height: 52.h,
            child: OutlinedButton.icon(
              onPressed: () => setState(() => _mode = _SettingsMode.password),
              style: OutlinedButton.styleFrom(
                foregroundColor: palette.text,
                side: BorderSide(color: palette.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
                textStyle: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: Icon(Icons.lock_outline_rounded, size: 20.sp),
              label: const Text('Changer le mot de passe'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEdit(BuildContext context, ProfileSettingsState state) {
    final palette = MyPalette.of(context);
    final profile = state.profile;
    if (profile == null) {
      return _buildView(context, state);
    }
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ModeHeader(
            title: 'Modifier le profil',
            subtitle: 'Seuls les champs modifiés seront envoyés.',
            onBack: state.isSaving
                ? null
                : () => setState(() => _mode = _SettingsMode.view),
            palette: palette,
          ),
          SizedBox(height: 18.h),
          _EditProfileForm(
            profile: profile,
            isSaving: state.isSaving,
            onSubmit: (request) => context.read<ProfileSettingsBloc>().add(
              ProfileSettingsSaveRequested(request),
            ),
            onCancel: () => setState(() => _mode = _SettingsMode.view),
          ),
        ],
      ),
    );
  }

  Widget _buildPassword(BuildContext context, ProfileSettingsState state) {
    final palette = MyPalette.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ModeHeader(
            title: 'Changer le mot de passe',
            subtitle: 'Le nouveau mot de passe doit faire au moins 8 caractères.',
            onBack: state.isChangingPassword
                ? null
                : () => setState(() => _mode = _SettingsMode.view),
            palette: palette,
          ),
          SizedBox(height: 18.h),
          _ChangePasswordForm(
            isSubmitting: state.isChangingPassword,
            onSubmit: (request) => context.read<ProfileSettingsBloc>().add(
              ProfileSettingsPasswordChangeRequested(request),
            ),
            onCancel: () => setState(() => _mode = _SettingsMode.view),
          ),
        ],
      ),
    );
  }
}

class _ModeHeader extends StatelessWidget {
  const _ModeHeader({
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.palette,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onBack;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          onPressed: onBack,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(minWidth: 36.w, minHeight: 36.w),
          icon: Icon(Icons.arrow_back_rounded, color: palette.text),
          tooltip: 'Retour',
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: GoogleFonts.roboto(
                  color: palette.muted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileLoadError extends StatelessWidget {
  const _ProfileLoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, color: palette.muted, size: 40.sp),
            SizedBox(height: 12.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                color: palette.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16.h),
            FilledButton.icon(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: MyColors.primaryOrange,
                foregroundColor: MyColors.primaryBlack,
              ),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({required this.profile});

  final MyProfile profile;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final name = profile.name.trim();
    final username = profile.username?.trim() ?? '';
    final bio = profile.bio?.trim() ?? '';
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        children: [
          _ProfileAvatar(profile: profile, palette: palette),
          SizedBox(height: 12.h),
          Text(
            name.isEmpty ? 'Utilisateur' : name,
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (username.isNotEmpty) ...[
            SizedBox(height: 2.h),
            Text(
              '@$username',
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (bio.isNotEmpty) ...[
            SizedBox(height: 10.h),
            Text(
              bio,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                color: palette.text,
                fontSize: 13.sp,
                height: 1.45,
              ),
            ),
          ],
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _CountTile(
                  value: profile.followersCount,
                  label: 'Abonnés',
                  palette: palette,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _CountTile(
                  value: profile.followingCount,
                  label: 'Abonnements',
                  palette: palette,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.profile, required this.palette});

  final MyProfile profile;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    final fallback = _fallback();
    final url = profile.avatarUrl?.trim() ?? '';
    return ClipOval(
      child: SizedBox(
        width: 82.w,
        height: 82.w,
        child: url.isEmpty
            ? fallback
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              ),
      ),
    );
  }

  Widget _fallback() {
    final name = profile.name.trim();
    final initial = name.isEmpty ? '?' : name[0].toUpperCase();
    return Container(
      color: MyColors.primaryOrange.withValues(alpha: 0.16),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: GoogleFonts.roboto(
          color: MyColors.primaryOrange,
          fontSize: 28.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _CountTile extends StatelessWidget {
  const _CountTile({
    required this.value,
    required this.label,
    required this.palette,
  });

  final int value;
  final String label;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: palette.canvas,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: GoogleFonts.roboto(
              color: palette.muted,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoCard extends StatelessWidget {
  const _ProfileInfoCard({required this.profile});

  final MyProfile profile;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final rows = <(String, String?)>[
      ('Email', profile.email),
      ("Nom d'utilisateur", profile.username),
      ('Bio', profile.bio),
      ('Téléphone', profile.phone),
      ('Téléphone 2', profile.phone2),
      ('Ville', profile.city),
      ('Pays', profile.country),
      ('Nationalité', profile.nationality),
      ('Date de naissance', profile.birthDate),
      ('Adresse', profile.address),
      ("Identifiant de l'église", profile.churchId),
      ('Date de conversion', profile.conversionDate),
    ];
    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            _InfoRow(label: rows[i].$1, value: rows[i].$2, palette: palette),
            if (i < rows.length - 1)
              Divider(height: 1, color: palette.border),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.palette,
  });

  final String label;
  final String? value;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    final text = value?.trim() ?? '';
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 3,
            child: Text(
              text.isEmpty ? 'Non renseigné' : text,
              textAlign: TextAlign.end,
              style: GoogleFonts.roboto(
                color: text.isEmpty ? palette.muted : palette.text,
                fontSize: 12.sp,
                fontWeight: text.isEmpty ? FontWeight.w400 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.controller,
    required this.label,
    required this.palette,
    this.enabled = true,
    this.maxLines = 1,
    this.keyboardType,
    this.obscureText = false,
    this.onToggleObscure,
  });

  final TextEditingController controller;
  final String label;
  final MyPalette palette;
  final bool enabled;
  final int maxLines;
  final TextInputType? keyboardType;
  final bool obscureText;
  final VoidCallback? onToggleObscure;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: palette.border),
    );
    return TextFormField(
      controller: controller,
      enabled: enabled,
      maxLines: obscureText ? 1 : maxLines,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: GoogleFonts.roboto(color: palette.text, fontSize: 14.sp),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.roboto(color: palette.muted, fontSize: 13.sp),
        filled: true,
        fillColor: palette.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        border: border,
        enabledBorder: border,
        disabledBorder: border,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: MyColors.primaryOrange),
        ),
        suffixIcon: onToggleObscure == null
            ? null
            : IconButton(
                onPressed: enabled ? onToggleObscure : null,
                icon: Icon(
                  obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: palette.muted,
                ),
                tooltip: obscureText
                    ? 'Afficher le mot de passe'
                    : 'Masquer le mot de passe',
              ),
      ),
    );
  }
}

class _EditProfileForm extends StatefulWidget {
  const _EditProfileForm({
    required this.profile,
    required this.isSaving,
    required this.onSubmit,
    required this.onCancel,
  });

  final MyProfile profile;
  final bool isSaving;
  final ValueChanged<UpdateProfileRequest> onSubmit;
  final VoidCallback onCancel;

  @override
  State<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<_EditProfileForm> {
  late final Map<String, String?> _original;
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _original = {
      'name': widget.profile.name,
      'username': widget.profile.username,
      'bio': widget.profile.bio,
      'avatarUrl': widget.profile.avatarUrl,
      'coverUrl': widget.profile.coverUrl,
      'city': widget.profile.city,
      'country': widget.profile.country,
      'phone': widget.profile.phone,
      'phone2': widget.profile.phone2,
      'birthDate': widget.profile.birthDate,
      'address': widget.profile.address,
      'nationality': widget.profile.nationality,
      'churchId': widget.profile.churchId,
      'conversionDate': widget.profile.conversionDate,
    };
    _controllers = {
      for (final entry in _original.entries)
        entry.key: TextEditingController(text: entry.value ?? ''),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final changes = <String, String?>{};
    for (final entry in _controllers.entries) {
      final original = (_original[entry.key] ?? '').trim();
      final current = entry.value.text.trim();
      if (current == original) continue;
      changes[entry.key] = current.isEmpty ? null : current;
    }
    if (changes.isEmpty) {
      widget.onCancel();
      return;
    }
    widget.onSubmit(UpdateProfileRequest.fromChanges(changes));
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final enabled = !widget.isSaving;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ProfileField(
          controller: _controllers['name']!,
          label: 'Nom',
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['username']!,
          label: "Nom d'utilisateur",
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['bio']!,
          label: 'Bio',
          palette: palette,
          enabled: enabled,
          maxLines: 3,
          keyboardType: TextInputType.multiline,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['avatarUrl']!,
          label: "URL de l'avatar",
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.url,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['coverUrl']!,
          label: 'URL de la couverture',
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.url,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['phone']!,
          label: 'Téléphone',
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['phone2']!,
          label: 'Téléphone 2',
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['city']!,
          label: 'Ville',
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['country']!,
          label: 'Pays',
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['nationality']!,
          label: 'Nationalité',
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['birthDate']!,
          label: 'Date de naissance',
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.datetime,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['address']!,
          label: 'Adresse',
          palette: palette,
          enabled: enabled,
          maxLines: 2,
          keyboardType: TextInputType.streetAddress,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['churchId']!,
          label: "Identifiant de l'église",
          palette: palette,
          enabled: enabled,
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _controllers['conversionDate']!,
          label: 'Date de conversion',
          palette: palette,
          enabled: enabled,
          keyboardType: TextInputType.datetime,
        ),
        SizedBox(height: 22.h),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50.h,
                child: OutlinedButton(
                  onPressed: enabled ? widget.onCancel : null,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: palette.text,
                    side: BorderSide(color: palette.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: const Text('Annuler'),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: SizedBox(
                height: 50.h,
                child: FilledButton(
                  onPressed: enabled ? _submit : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: MyColors.primaryOrange,
                    foregroundColor: MyColors.primaryBlack,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: widget.isSaving
                      ? SizedBox(
                          width: 18.sp,
                          height: 18.sp,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(
                              MyColors.primaryBlack,
                            ),
                          ),
                        )
                      : const Text('Enregistrer'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ChangePasswordForm extends StatefulWidget {
  const _ChangePasswordForm({
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
  });

  final bool isSubmitting;
  final ValueChanged<ChangePasswordRequest> onSubmit;
  final VoidCallback onCancel;

  @override
  State<_ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<_ChangePasswordForm> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  String? _localError;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final current = _currentController.text;
    final newPassword = _newController.text;
    final confirmation = _confirmController.text;

    String? error;
    if (current.isEmpty) {
      error = 'Mot de passe actuel requis.';
    } else if (newPassword.length < 8) {
      error = 'Le nouveau mot de passe doit contenir au moins 8 caractères.';
    } else if (confirmation != newPassword) {
      error = 'La confirmation ne correspond pas.';
    }

    setState(() => _localError = error);
    if (error != null) return;

    widget.onSubmit(
      ChangePasswordRequest(
        currentPassword: current,
        newPassword: newPassword,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final enabled = !widget.isSubmitting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ProfileField(
          controller: _currentController,
          label: 'Mot de passe actuel',
          palette: palette,
          enabled: enabled,
          obscureText: _obscureCurrent,
          onToggleObscure: () =>
              setState(() => _obscureCurrent = !_obscureCurrent),
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _newController,
          label: 'Nouveau mot de passe',
          palette: palette,
          enabled: enabled,
          obscureText: _obscureNew,
          onToggleObscure: () => setState(() => _obscureNew = !_obscureNew),
        ),
        SizedBox(height: 12.h),
        _ProfileField(
          controller: _confirmController,
          label: 'Confirmer le nouveau mot de passe',
          palette: palette,
          enabled: enabled,
          obscureText: _obscureConfirm,
          onToggleObscure: () =>
              setState(() => _obscureConfirm = !_obscureConfirm),
        ),
        if (_localError != null) ...[
          SizedBox(height: 10.h),
          Text(
            _localError!,
            style: GoogleFonts.roboto(
              color: MyColors.primaryRed,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        SizedBox(height: 22.h),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50.h,
                child: OutlinedButton(
                  onPressed: enabled ? widget.onCancel : null,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: palette.text,
                    side: BorderSide(color: palette.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: const Text('Annuler'),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: SizedBox(
                height: 50.h,
                child: FilledButton(
                  onPressed: enabled ? _submit : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: MyColors.primaryOrange,
                    foregroundColor: MyColors.primaryBlack,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: widget.isSubmitting
                      ? SizedBox(
                          width: 18.sp,
                          height: 18.sp,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(
                              MyColors.primaryBlack,
                            ),
                          ),
                        )
                      : const Text('Valider'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
