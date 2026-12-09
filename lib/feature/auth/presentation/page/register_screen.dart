import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/password_text_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/login_screen.dart';
import 'package:lpdv_tv/screen_overview.dart';

import '../bloc/register_bloc.dart';
import '../bloc/event/register_event.dart';
import '../bloc/state/register_state.dart';

/// Code pays envoyé à l'API → libellé affiché.
const _countries = <String, String>{
  'CI': "Côte d'Ivoire",
  'FR': 'France',
  'BE': 'Belgique',
  'CA': 'Canada',
  'SN': 'Sénégal',
  'ML': 'Mali',
  'NE': 'Niger',
  'TG': 'Togo',
  'BJ': 'Bénin',
  'CM': 'Cameroun',
};

const _stepLabels = ['Compte', 'Coordonnées', 'Vie chrétienne'];

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _stepKeys = List.generate(
    _stepLabels.length,
    (_) => GlobalKey<FormState>(),
  );
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _churchIdController = TextEditingController();
  final _bloc = RegisterBloc(repository: getIt<AuthenRegisterUsecase>());

  int _step = 0;
  bool _forward = true;
  bool _obscurePassword = true;
  bool _churchIdSubmitted = false;
  DateTime? _birthDate;
  String? _country;
  DateTime? _conversionDate;

  int get _lastStep => _stepLabels.length - 1;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _churchIdController.dispose();
    _bloc.close();
    super.dispose();
  }

  /// Messages dérivés de l'état du BLoC (champ « pur » = jamais touché).
  String? _nameErrorOf(TextFormz field) =>
      field.isPure || field.isValid ? null : 'Nom requis';

  String? _emailErrorOf(EmailFormz field) =>
      field.isPure || field.isValid ? null : 'Email invalide';

  String? _passwordErrorOf(PasswordTextFormz field) =>
      field.isPure ? null : _validatePassword(field.value);

  static final _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  /// `churchId` facultatif, mais l'API exige un UUID quand il est fourni
  /// (sinon elle répond `400 Internal server error`).
  String? _churchIdErrorOf(String value) {
    final id = value.trim();
    if (id.isEmpty || _uuidPattern.hasMatch(id)) {
      return null;
    }
    return 'Identifiant église invalide (UUID attendu)';
  }

  bool _validateCurrentStep() {
    if (_step == 0) {
      // Marque les champs comme touchés pour que le BLoC expose les erreurs.
      _bloc
        ..add(RegisterEvent.nameChanged(_nameController.text))
        ..add(RegisterEvent.emailChanged(_emailController.text))
        ..add(RegisterEvent.passwordChanged(_passwordController.text));

      return _nameController.text.trim().isNotEmpty &&
          EmailFormz.dirty(_emailController.text).isValid &&
          PasswordTextFormz.dirty(_passwordController.text).isValid &&
          _validatePassword(_passwordController.text) == null;
    }
    return _stepKeys[_step].currentState?.validate() ?? false;
  }

  void _next() {
    if (!_validateCurrentStep()) {
      return;
    }
    setState(() {
      _forward = true;
      _step++;
    });
  }

  void _back() {
    setState(() {
      _forward = false;
      _step--;
    });
  }

  Future<void> _pickDate({required bool isBirthDate}) async {
    final now = DateTime.now();
    final current = isBirthDate ? _birthDate : _conversionDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(1950),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(primary: MyColors.primaryOrange),
        ),
        child: child!,
      ),
    );
    if (picked == null || !mounted) {
      return;
    }

    setState(() {
      if (isBirthDate) {
        _birthDate = picked;
      } else {
        _conversionDate = picked;
      }
    });
    // _bloc.add(
    //   isBirthDate
    //       ? RegisterEvent.birthDateChanged(picked.toIso8601String())
    //       : RegisterEvent.conversionDateChanged(picked.toIso8601String()),
    // );
    _bloc.add(
      isBirthDate
          ? RegisterEvent.birthDateChanged(picked.toIso8601String())
          : RegisterEvent.conversionDateChanged(picked.toIso8601String()),
    );
  }

  void _onCountryChanged(String? code) {
    setState(() => _country = code);
    _bloc.add(RegisterEvent.countryChanged(code ?? ''));
  }

  void _submit() {
    if (!_validateCurrentStep()) {
      return;
    }
    final churchError = _churchIdErrorOf(_churchIdController.text);
    setState(() => _churchIdSubmitted = churchError != null);
    if (churchError != null) {
      AppAlert.showError(context, churchError);
      return;
    }
    _bloc.add(RegisterEvent.submitted());
  }

  void _onStatusChanged(BuildContext context, RegisterState state) {
    if (state.status.isSuccess) {
      AppAlert.showSuccess(context, 'Succèss information', showOnTop: true);
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const OverviewScreen()),
        (route) => false,
      );
      return;
    }

    if (state.status.isFailure) {
      return AppAlert.showError(showOnTop: true, context, state.errorMessage);
    }
  }

  @override
  void initState() {
    _bloc.add(
      RegisterEvent.churchIdChanged("00000000-0000-0000-0000-000000000000"),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<RegisterBloc, RegisterState>(
      bloc: _bloc,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStatusChanged,
      child: BlocBuilder<RegisterBloc, RegisterState>(
        bloc: _bloc,
        builder: (context, state) {
          final isLoading = state.status == FormzSubmissionStatus.inProgress;
          return Scaffold(
            backgroundColor: palette.canvas,
            appBar: AppBar(
              backgroundColor: palette.canvas,
              elevation: 0,
              automaticallyImplyLeading: false,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_step == 0) _buildHeader(),
                    if (_step != 0)
                      Container(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "LPDV ",
                                style: GoogleFonts.roboto(
                                  color: MyColors.secondaryblue,
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              TextSpan(
                                text: "TV",
                                style: GoogleFonts.roboto(
                                  color: MyColors.primaryOrange,
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    SizedBox(height: 28.h),
                    // AppStepper(labels: _stepLabels, currentStep: _step),
                    SizedBox(height: 7.h),
                    _buildSectionTitle(switch (_step) {
                      0 => '',
                      1 => 'Étape ${_step + 1} : Coordonnées ',
                      2 => 'Étape ${_step + 1} : Vie chrétienne',
                      _ => 'Étape ${_step + 1} sur ${_stepLabels.length}',
                    }, isStepTitle: _step > 0),
                    switch (_step) {
                      1 => Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Text(
                          'Vos coordonnées seront utilisées pour vous envoyer une notification de ce type.',
                          style: GoogleFonts.roboto(
                            color: palette.muted,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      2 => // Third step content
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Text(
                          'Les informations relatives à votre communauté nous permettent de personnaliser nos contenus afin de mieux répondre à vos besoins et à vos centres d’intérêt.',
                          style: GoogleFonts.roboto(
                            color: palette.muted,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      _ => SizedBox(height: 6.h),
                    },
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: _stepTransition,
                      child: KeyedSubtree(
                        key: ValueKey(_step),
                        child: _buildCurrentStep(),
                      ),
                    ),
                    if (_step == 2) ...[
                      SizedBox(height: 50.h),
                      _buildActions(isLoading),
                    ],
                    if (_step < 2) ...[
                      SizedBox(height: 32.h),
                      _buildActions(isLoading),
                    ],
                    SizedBox(height: 20.h),
                    _buildLoginLink(isLoading),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Glissement horizontal dans le sens de la navigation (avance ou retour).
  Widget _stepTransition(Widget child, Animation<double> animation) {
    final direction = _forward ? 1.0 : -1.0;
    final isIncoming = child.key == ValueKey(_step);
    final start = isIncoming ? direction * 0.12 : -direction * 0.12;
    final slide = Tween<Offset>(
      begin: Offset(start, 0),
      end: Offset.zero,
    ).animate(animation);
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(position: slide, child: child),
    );
  }

  Widget _buildCurrentStep() {
    switch (_step) {
      case 0:
        return _buildAccountStep();
      case 1:
        return _buildContactStep();
      default:
        return _buildChurchStep();
    }
  }

  Widget _buildAccountStep() {
    final palette = MyPalette.of(context);
    return Form(
      key: _stepKeys[0],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) => previous.name != current.name,
            builder: (context, state) => ProductionFormCustomer(
              controller: _nameController,
              inputLabel: 'Nom complet',
              textLabel: 'Jean Dupont',
              icon: Icons.person_outline,
              letSpace: const [],
              errorText: _nameErrorOf(state.name),
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.nameChanged(v)),
            ),
          ),
          SizedBox(height: 16.h),
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) => previous.email != current.email,
            builder: (context, state) => ProductionFormCustomer(
              controller: _emailController,
              inputLabel: 'Email',
              textLabel: 'votre@email.com',
              textInputType: TextInputType.emailAddress,
              icon: Icons.email_outlined,
              errorText: _emailErrorOf(state.email),
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.emailChanged(v)),
            ),
          ),
          SizedBox(height: 16.h),
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) =>
                previous.password != current.password,
            builder: (context, state) => ProductionFormCustomer(
              controller: _passwordController,
              inputLabel: 'Mot de passe',
              textLabel: '••••••••',
              letSpace: const [],
              obscureText: _obscurePassword,
              icon: Icons.lock_outlined,
              sufixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: palette.muted,
                  size: 20.sp,
                ),
                tooltip: _obscurePassword ? 'Afficher' : 'Masquer',
              ),
              errorText: _passwordErrorOf(state.password),
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.passwordChanged(v)),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            '8 caractères minimum, dont un caractère spécial',
            style: GoogleFonts.roboto(
              color: palette.muted,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactStep() {
    return Form(
      key: _stepKeys[1],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) => previous.phone != current.phone,
            builder: (context, state) => ProductionFormCustomer(
              controller: _phoneController,
              inputLabel: 'Téléphone',
              textLabel: '+225 07 00 00 00',
              textInputType: TextInputType.phone,
              letSpace: const [],
              icon: Icons.phone_rounded,
              errorText: null,
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.phoneChanged(v)),
            ),
          ),
          SizedBox(height: 16.h),
          _buildCountryDropdown(),
          SizedBox(height: 16.h),
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) => previous.city != current.city,
            builder: (context, state) => ProductionFormCustomer(
              controller: _cityController,
              inputLabel: 'Ville',
              textLabel: 'Votre ville',
              letSpace: const [],
              icon: Icons.location_city_rounded,
              errorText: null,
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.cityChanged(v)),
            ),
          ),
          SizedBox(height: 16.h),
          _buildDateField(
            label: 'Date de naissance',
            icon: Icons.cake_rounded,
            value: _birthDate,
            onTap: () => _pickDate(isBirthDate: true),
          ),
        ],
      ),
    );
  }

  Widget _buildChurchStep() {
    return Form(
      key: _stepKeys[2],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            buildWhen: (previous, current) =>
                previous.churchId != current.churchId,
            builder: (context, state) => ProductionFormCustomer(
              controller: _churchIdController,
              inputLabel: 'Identifiant église',
              textLabel: 'UUID de votre église (facultatif)',
              icon: Icons.church_outlined,
              errorText: _churchIdSubmitted
                  ? _churchIdErrorOf(_churchIdController.text)
                  : null,
              msgError: '',
              onChanged: (v) => _bloc.add(RegisterEvent.churchIdChanged(v)),
            ),
          ),
          SizedBox(height: 16.h),
          _buildDateField(
            label: 'Date de conversion',
            icon: Icons.favorite_outline,
            value: _conversionDate,
            onTap: () => _pickDate(isBirthDate: false),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(bool isLoading) {
    final isLast = _step == _lastStep;
    return Row(
      children: [
        if (_step > 0) ...[
          TextButton(
            onPressed: _back,
            style: TextButton.styleFrom(
              foregroundColor: MyPalette.of(context).muted,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
            ),
            child: Text(
              'Retour',
              style: GoogleFonts.roboto(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 8.w),
        ],
        Expanded(
          child: BlocBuilder<RegisterBloc, RegisterState>(
            bloc: _bloc,
            builder: (context, state) {
              return PrimaryButton(
                label: isLast ? "S'inscrire" : 'Continuer',
                isLoading: state.status.isInProgress,
                borderRadius: 12.r,
                onPressed: state.status.isInProgress || !state.isValide
                    ? null
                    : (isLast ? _submit : _next),
              );
            },
          ),
        ),
      ],
    );
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) {
      return 'Mot de passe requis';
    }
    if (v.length < 8) {
      return '8 caractères minimum';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(v)) {
      return 'Caractère spécial requis';
    }
    return null;
  }

  Widget _buildHeader() {
    final palette = MyPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "LPDV ",
                  style: GoogleFonts.roboto(
                    color: MyColors.secondaryblue,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: "TV",
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 16.h),
        Text(
          'Bienvenue sur votre plateforme',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          'Créer votre compte dès maintenant',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Rejoignez la communauté et suivez vos lectures, favoris et directs.',
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, {required bool isStepTitle}) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.roboto(
        color: MyColors.primaryOrange,
        fontSize: isStepTitle ? 17.sp : 0.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildFieldLabel(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: MyColors.primaryOrange, size: 20.sp),
        SizedBox(width: 8.w),
        Text(
          label,
          style: GoogleFonts.roboto(
            color: MyColors.primaryGray,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  InputDecoration _fieldDecoration() {
    final palette = MyPalette.of(context);
    return InputDecoration(
      filled: true,
      fillColor: palette.surface,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: palette.border),
        borderRadius: BorderRadius.circular(12.r),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyColors.primaryOrange),
        borderRadius: BorderRadius.circular(12.r),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
    );
  }

  Widget _buildDateField({
    required String label,
    required IconData icon,
    required DateTime? value,
    required VoidCallback onTap,
  }) {
    final palette = MyPalette.of(context);
    final text = value == null
        ? 'Sélectionner une date'
        : DateFormat('dd/MM/yyyy').format(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(icon, label),
        SizedBox(height: 8.h),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: InputDecorator(
            decoration: _fieldDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    text,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.roboto(
                      color: value == null ? palette.muted : palette.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.calendar_today_rounded,
                  color: MyColors.primaryOrange,
                  size: 18.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCountryDropdown() {
    final palette = MyPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(Icons.public_rounded, 'Pays'),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          initialValue: _country,
          hint: Text(
            'Sélectionner un pays',
            style: GoogleFonts.roboto(
              color: palette.muted,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          items: _countries.entries
              .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
              .toList(),
          onChanged: _onCountryChanged,
          // validator: (v) => v == null ? 'Pays requis' : null,
          decoration: _fieldDecoration(),
          dropdownColor: palette.surface,
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginLink(bool isLoading) {
    final palette = MyPalette.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Déjà un compte ? ',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        TextButton(
          onPressed: isLoading
              ? null
              : () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const LoginScreen())),
          style: TextButton.styleFrom(
            foregroundColor: MyColors.primaryOrange,
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Se connecter',
            style: GoogleFonts.roboto(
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
