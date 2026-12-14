import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:formz/formz.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/constat/app_colors.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_login_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/event/register_event.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/state/register_state.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';
import 'package:lpdv_tv/screen_overview.dart';
import '../bloc/login_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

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

    // _bloc.add(SubmittedLogin());
  }

  Widget _fieldIcon(IconData icon) {
    return Icon(icon, color: MyColors.primaryOrange, size: 20.sp);
  }

  void _onStatusChanged(BuildContext context, LoginState state) {
    switch (state.status) {
      case FormzSubmissionStatus.success:
        if (!context.mounted) {
          return;
        }
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const OverviewScreen()),
          (route) => false,
        );
        if (!context.mounted) {
          return;
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            AppAlert.showSuccess(context, 'Connexion réussie', showOnTop: true);
          }
        });
        return;
      case FormzSubmissionStatus.failure:
        if (!context.mounted) {
          return;
        }
        return AppAlert.showError(context, state.errorMessage, showOnTop: true);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocProvider(
      create: (context) =>
          AuthenLoginBloc(repository: getIt<AuthenLoginUsecase>()),
      child: BlocListener<AuthenLoginBloc, LoginState>(
        listener: (context, state) => _onStatusChanged(context, state),
        child: BlocBuilder<AuthenLoginBloc, LoginState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: palette.canvas,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            margin: EdgeInsets.only(bottom: 20.h, top: 20.h),
                            child: SizedBox(
                              height: 19.h,
                              width: 19.w,
                              child: SvgPicture.asset(
                                assets.images.navigator.arrowBack.path,
                                width: 12.w,
                                height: 12.h,
                              ),
                            ),
                          ),
                        ),
                      ),
                      _enter(_buildBrand(), 0),

                      _enter(_buildHeader(), 1),
                      SizedBox(height: 32.h),
                      _enter(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            BlocBuilder<AuthenLoginBloc, LoginState>(
                              builder: (context, state) {
                                return ProductionFormCustomer(
                                  readOnly: state.status.isInProgress,
                                  controller: _emailController,
                                  inputLabel: 'Email',
                                  textLabel: 'votre@email.com',
                                  textInputType: TextInputType.emailAddress,
                                  prefixIcon: _fieldIcon(Icons.email_rounded),
                                  errorText:
                                      state.email.isPure || state.email.isValid
                                      ? null
                                      : 'Champs obligatoir',
                                  msgError: '',
                                  onChanged: (v) {
                                    context.read<AuthenLoginBloc>().add(
                                      EmailChangedLogin(v),
                                    );
                                    if (_emailError != null) {
                                      setState(() => _emailError = null);
                                    }
                                  },
                                );
                              },
                            ),
                            SizedBox(height: 16.h),
                            BlocBuilder<AuthenLoginBloc, LoginState>(
                              builder: (context, state) {
                                return ProductionFormCustomer(
                                  readOnly: state.status.isInProgress,
                                  controller: _passwordController,
                                  inputLabel: 'Mot de passe',
                                  textLabel: '••••••••',
                                  letSpace: const [],
                                  obscureText: _obscurePassword,
                                  prefixIcon: _fieldIcon(Icons.lock_rounded),
                                  sufixIcon: IconButton(
                                    onPressed: () => setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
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
                                  errorText:
                                      state.password.isPure ||
                                          state.password.isValid
                                      ? null
                                      : 'Champs obligatoir',
                                  msgError: '',
                                  onChanged: (v) {
                                    context.read<AuthenLoginBloc>().add(
                                      PasswordChangedLogin(v),
                                    );
                                    if (_passwordError != null) {
                                      setState(() => _passwordError = null);
                                    }
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                        2,
                      ),
                      SizedBox(height: 28.h),
                      _enter(
                        BlocBuilder<AuthenLoginBloc, LoginState>(
                          builder: (context, state) {
                            return PrimaryButton(
                              label: 'Se connecter',
                              isLoading:
                                  state.status ==
                                  FormzSubmissionStatus.inProgress,
                              onPressed:
                                  state.status.isInProgress || !state.isValide
                                  ? null
                                  : () {
                                      context.read<AuthenLoginBloc>().add(
                                        LoginEvent.submitted(),
                                      );
                                    },
                            );
                          },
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
      ),
    );
  }

  Widget _buildBrand() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'LPDV ',
            style: GoogleFonts.roboto(
              color: MyColors.secondaryblue,
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          TextSpan(
            text: 'TV',
            style: GoogleFonts.roboto(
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
        SizedBox(height: 16.h),
        Text(
          'Content de vous revoir',
          style: GoogleFonts.inter(
            color: palette.text,
            fontSize: 17.sp,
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
          onPressed: () => Navigator.pop(context),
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

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Container(
          margin: EdgeInsets.only(left: 14.w),
          padding: EdgeInsets.all(11.w),
          child: Icon(icon, size: 19.sp, color: AppColors.ink),
        ),
      ),
    );
  }
}
