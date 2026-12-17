import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';

/// Écran de changement du mot de passe de l'utilisateur connecté.
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Widget _fieldIcon(IconData icon) {
    return Icon(icon, color: MyColors.primaryOrange, size: 20.sp);
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocProvider(
      create: (_) => getIt<ProfileSettingsBloc>(),
      child: BlocListener<ProfileSettingsBloc, ProfileSettingsState>(
        listener: (context, state) {
          if (state.passwordChanged) {
            Navigator.of(context).pop(true);
            return;
          }
          if (state.passwordError != null) {
            AppAlert.showError(context, state.passwordError!, showOnTop: true);
            context.read<ProfileSettingsBloc>().add(
              const ProfileSettingsPasswordFeedbackConsumed(),
            );
          }
        },
        child: BlocBuilder<ProfileSettingsBloc, ProfileSettingsState>(
          builder: (context, state) {
            final isSubmitting = state.isChangingPassword;
            return Scaffold(
              backgroundColor: palette.canvas,
              appBar: AppBar(
                backgroundColor: palette.canvas,
                elevation: 0,
                leading: AppBackNavigator(),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Changer le mot de passe',
                        style: GoogleFonts.roboto(
                          color: palette.text,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'Choisissez un nouveau mot de passe : 8 caractères minimum, avec majuscule, minuscule, chiffre et symbole.',
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      ProductionFormCustomer(
                        readOnly: isSubmitting,
                        controller: _currentController,
                        inputLabel: 'Mot de passe actuel',
                        textLabel: '••••••••',
                        obscureText: _obscureCurrent,
                        prefixIcon: _fieldIcon(Icons.lock_rounded),
                        sufixIcon: IconButton(
                          onPressed: () => setState(
                            () => _obscureCurrent = !_obscureCurrent,
                          ),
                          icon: Icon(
                            _obscureCurrent
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            color: palette.muted,
                            size: 20.sp,
                          ),
                        ),
                        errorText:
                            state.currentPassword.isPure ||
                                state.currentPassword.isValid
                            ? null
                            : 'Champs obligatoire',
                        msgError: '',
                        onChanged: (v) {
                          context.read<ProfileSettingsBloc>().add(
                            ProfileSettingsCurrentPasswordChanged(v),
                          );
                        },
                      ),
                      SizedBox(height: 16.h),
                      ProductionFormCustomer(
                        readOnly: isSubmitting,
                        controller: _newController,
                        inputLabel: 'Nouveau mot de passe',
                        textLabel: '••••••••',
                        obscureText: _obscureNew,
                        prefixIcon: _fieldIcon(Icons.lock_rounded),
                        sufixIcon: IconButton(
                          onPressed: () =>
                              setState(() => _obscureNew = !_obscureNew),
                          icon: Icon(
                            _obscureNew
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            color: palette.muted,
                            size: 20.sp,
                          ),
                        ),
                        errorText:
                            state.newPassword.isPure ||
                                state.newPassword.isValid
                            ? null
                            : 'Champs obligatoire',
                        msgError: '',
                        onChanged: (v) {
                          context.read<ProfileSettingsBloc>().add(
                            ProfileSettingsNewPasswordChanged(v),
                          );
                        },
                      ),
                      SizedBox(height: 16.h),
                      ProductionFormCustomer(
                        readOnly: isSubmitting,
                        controller: _confirmController,
                        inputLabel: 'Confirmer le nouveau mot de passe',
                        textLabel: '••••••••',
                        obscureText: _obscureConfirm,
                        prefixIcon: _fieldIcon(Icons.lock_rounded),
                        sufixIcon: IconButton(
                          onPressed: () => setState(
                            () => _obscureConfirm = !_obscureConfirm,
                          ),
                          icon: Icon(
                            _obscureConfirm
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            color: palette.muted,
                            size: 20.sp,
                          ),
                        ),
                        errorText:
                            state.confirmPassword.isPure ||
                                !state.confirmPassword.isValid
                            ? (state.confirmPassword.isPure
                                  ? null
                                  : 'Champs obligatoire')
                            : (state.confirmPassword.value !=
                                      state.newPassword.value
                                  ? 'Les mots de passe ne correspondent pas'
                                  : null),
                        msgError: '',
                        onChanged: (v) {
                          context.read<ProfileSettingsBloc>().add(
                            ProfileSettingsConfirmPasswordChanged(v),
                          );
                        },
                      ),
                      SizedBox(height: 28.h),
                      PrimaryButton(
                        label: 'Enregistrer',
                        isLoading: isSubmitting,
                        onPressed: isSubmitting || !state.isPasswordFormValid
                            ? null
                            : () {
                                context.read<ProfileSettingsBloc>().add(
                                  const ProfileSettingsPasswordSubmitted(),
                                );
                              },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
