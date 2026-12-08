import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/screen_overview.dart';

import '../bloc/authenfication_state.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _bloc = LoginBloc();
  String? _emailError;
  String? _passwordError;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _bloc.close();
    super.dispose();
  }

  /// Entrée échelonnée : chaque bloc monte en fondu avec un léger glissement.
  Widget _enter(Widget child, int order) {
    return child
        .animate(delay: (80 * order).ms)
        .fadeIn(duration: 420.ms, curve: Curves.easeOut)
        .slideY(
          begin: 0.08,
          end: 0,
          duration: 420.ms,
          curve: Curves.easeOutCubic,
        );
  }

  /// Valide les champs et affiche les erreurs sous chaque champ.
  bool _validateFields() {
    setState(() {
      _emailError = _emailController.text.trim().isEmpty
          ? 'Email requis'
          : null;
      _passwordError = _passwordController.text.isEmpty
          ? 'Mot de passe requis'
          : null;
    });
    return _emailError == null && _passwordError == null;
  }

  void _submit() {
    if (!_validateFields()) {
      return;
    }

    _bloc.add(const LoginSubmitted());
  }

  Widget _fieldIcon(IconData icon) {
    return Icon(icon, color: MyColors.primaryOrange, size: 20.sp);
  }

  void _onStatusChanged(BuildContext context, AuthenficationState state) {
    switch (state.status) {
      case FormzSubmissionStatus.success:
        AppAlert.showSuccess(context, 'Connexion réussie');
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const OverviewScreen()),
          (route) => false,
        );
      case FormzSubmissionStatus.failure:
        AppAlert.showError(context, state.errorMessage);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<LoginBloc, AuthenficationState>(
      bloc: _bloc,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStatusChanged,
      child: BlocBuilder<LoginBloc, AuthenficationState>(
        bloc: _bloc,
        builder: (context, state) {
          final isLoading = state.status == FormzSubmissionStatus.inProgress;
          return Scaffold(
            backgroundColor: palette.canvas,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              automaticallyImplyLeading: true,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _enter(_buildBrand(), 0),
                    SizedBox(height: 32.h),
                    _enter(_buildHeader(), 1),
                    SizedBox(height: 32.h),
                    _enter(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ProductionFormCustomer(
                            controller: _emailController,
                            inputLabel: 'Email',
                            textLabel: 'votre@email.com',
                            textInputType: TextInputType.emailAddress,
                            prefixIcon: _fieldIcon(Icons.email_rounded),
                            errorText: _emailError,
                            msgError: '',
                            onChanged: (v) {
                              _bloc.add(LoginEmailChanged(v));
                              if (_emailError != null) {
                                setState(() => _emailError = null);
                              }
                            },
                          ),
                          SizedBox(height: 16.h),
                          ProductionFormCustomer(
                            controller: _passwordController,
                            inputLabel: 'Mot de passe',
                            textLabel: '••••••••',
                            letSpace: const [],
                            obscureText: _obscurePassword,
                            prefixIcon: _fieldIcon(Icons.lock_rounded),
                            sufixIcon: IconButton(
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                color: MyPalette.of(context).muted,
                                size: 20.sp,
                              ),
                              tooltip: _obscurePassword
                                  ? 'Afficher'
                                  : 'Masquer',
                            ),
                            errorText: _passwordError,
                            msgError: '',
                            onChanged: (v) {
                              _bloc.add(LoginPasswordChanged(v));
                              if (_passwordError != null) {
                                setState(() => _passwordError = null);
                              }
                            },
                          ),
                        ],
                      ),
                      2,
                    ),
                    SizedBox(height: 28.h),
                    _enter(
                      PrimaryButton(
                        label: 'Se connecter',
                        isLoading: isLoading,
                        onPressed: _submit,
                      ),
                      3,
                    ),
                    SizedBox(height: 24.h),
                    _enter(_buildRegisterLink(), 4),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBrand() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'LPDV ',
            style: GoogleFonts.inter(
              color: MyPalette.of(context).text,
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          TextSpan(
            text: 'TV',
            style: GoogleFonts.inter(
              color: MyColors.primaryOrange,
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final palette = MyPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: MyColors.primaryOrange,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          'Content de vous revoir',
          style: GoogleFonts.inter(
            color: palette.text,
            fontSize: 26.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Connectez-vous pour retrouver vos plans de lecture et vos favoris.',
          style: GoogleFonts.inter(
            color: palette.muted,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterLink() {
    final palette = MyPalette.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Pas encore de compte ? ',
          style: GoogleFonts.inter(
            color: palette.text,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RegisterScreen()),
          ),
          style: TextButton.styleFrom(
            foregroundColor: MyColors.primaryOrange,
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Créer un compte',
            style: GoogleFonts.inter(
              color: MyColors.primaryOrange,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
