import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/cutome_widgets/widget_view.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';

/// Écran de mise à jour du profil de l'utilisateur connecté.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final ProfileSettingsBloc _bloc;

  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _bioController = TextEditingController();
  final _phoneController = TextEditingController();
  final _phone2Controller = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _countryController = TextEditingController();
  final _nationalityController = TextEditingController();
  final _churchIdController = TextEditingController();
  final _avatarUrlController = TextEditingController();
  final _coverUrlController = TextEditingController();

  MyProfile? _profile;
  DateTime? _birthDate;
  DateTime? _conversionDate;
  bool _initialized = false;
  String? _nameError;
  String? _lastLoadError;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<ProfileSettingsBloc>();
    _bloc.add(const ProfileSettingsLoadRequested());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    _phoneController.dispose();
    _phone2Controller.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _nationalityController.dispose();
    _churchIdController.dispose();
    _avatarUrlController.dispose();
    _coverUrlController.dispose();
    _bloc.close();
    super.dispose();
  }

  void _fillForm(MyProfile profile) {
    _profile = profile;
    _nameController.text = profile.name;
    _usernameController.text = profile.username ?? '';
    _bioController.text = profile.bio ?? '';
    _phoneController.text = profile.phone ?? '';
    _phone2Controller.text = profile.phone2 ?? '';
    _addressController.text = profile.address ?? '';
    _cityController.text = profile.city ?? '';
    _countryController.text = profile.country ?? '';
    _nationalityController.text = profile.nationality ?? '';
    _churchIdController.text = profile.churchId ?? '';
    _avatarUrlController.text = profile.avatarUrl ?? '';
    _coverUrlController.text = profile.coverUrl ?? '';
    _birthDate = DateTime.tryParse(profile.birthDate ?? '');
    _conversionDate = DateTime.tryParse(profile.conversionDate ?? '');
    _initialized = true;
  }

  void _addTextChange(
    Map<String, String?> changes,
    String key,
    String value,
    String? original,
  ) {
    final current = value.trim();
    final normalizedCurrent = current.isEmpty ? null : current;
    final originalTrimmed = original?.trim();
    final normalizedOriginal =
        (originalTrimmed == null || originalTrimmed.isEmpty)
        ? null
        : originalTrimmed;
    if (normalizedCurrent != normalizedOriginal) {
      changes[key] = normalizedCurrent;
    }
  }

  void _addDateChange(
    Map<String, String?> changes,
    String key,
    DateTime? current,
    DateTime? original,
  ) {
    if (current == original) {
      return;
    }
    changes[key] = current?.toIso8601String();
  }

  void _save(BuildContext context) {
    final profile = _profile;
    if (profile == null) {
      return;
    }

    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Champs obligatoire');
      return;
    }
    setState(() => _nameError = null);

    final changes = <String, String?>{};
    _addTextChange(changes, 'name', name, profile.name);
    _addTextChange(
      changes,
      'username',
      _usernameController.text,
      profile.username,
    );
    _addTextChange(changes, 'bio', _bioController.text, profile.bio);
    _addTextChange(changes, 'phone', _phoneController.text, profile.phone);
    _addTextChange(changes, 'phone2', _phone2Controller.text, profile.phone2);
    _addTextChange(
      changes,
      'address',
      _addressController.text,
      profile.address,
    );
    _addTextChange(changes, 'city', _cityController.text, profile.city);
    _addTextChange(
      changes,
      'country',
      _countryController.text,
      profile.country,
    );
    _addTextChange(
      changes,
      'nationality',
      _nationalityController.text,
      profile.nationality,
    );
    _addTextChange(
      changes,
      'churchId',
      _churchIdController.text,
      profile.churchId,
    );
    _addTextChange(
      changes,
      'avatarUrl',
      _avatarUrlController.text,
      profile.avatarUrl,
    );
    _addTextChange(
      changes,
      'coverUrl',
      _coverUrlController.text,
      profile.coverUrl,
    );
    _addDateChange(
      changes,
      'birthDate',
      _birthDate,
      DateTime.tryParse(profile.birthDate ?? ''),
    );
    _addDateChange(
      changes,
      'conversionDate',
      _conversionDate,
      DateTime.tryParse(profile.conversionDate ?? ''),
    );

    if (changes.isEmpty) {
      AppAlert.showInfo(
        context,
        'Aucune modification à enregistrer.',
        showOnTop: true,
      );
      return;
    }

    context.read<ProfileSettingsBloc>().add(
      ProfileSettingsSaveRequested(UpdateProfileRequest.fromChanges(changes)),
    );
  }

  Future<void> _pickDate(
    BuildContext context, {
    required DateTime? initial,
    required ValueChanged<DateTime?> onChanged,
  }) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial ?? DateTime(now.year - 20),
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  Widget _sectionTitle(String title) {
    final palette = MyPalette.of(context);
    return Padding(
      padding: EdgeInsets.only(top: 8.h, bottom: 12.h),
      child: Text(
        title,
        style: GoogleFonts.roboto(
          color: palette.text,
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _fieldIcon(IconData icon) {
    return Icon(icon, color: MyColors.primaryOrange, size: 20.sp);
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocProvider.value(
      value: _bloc,
      child: BlocConsumer<ProfileSettingsBloc, ProfileSettingsState>(
        listener: (context, state) {
          if (state.profile != null && !_initialized) {
            setState(() => _fillForm(state.profile!));
          }
          if (state.saveSuccess) {
            Navigator.of(context).pop(true);
            return;
          }
          if (state.saveError != null) {
            AppAlert.showError(context, state.saveError!, showOnTop: true);
            context.read<ProfileSettingsBloc>().add(
              const ProfileSettingsSaveFeedbackConsumed(),
            );
          }
          if (state.loadError != null && state.loadError != _lastLoadError) {
            _lastLoadError = state.loadError;
            AppAlert.showError(context, state.loadError!, showOnTop: true);
          }
        },
        builder: (context, state) {
          final isBusy = state.isSaving;
          return Scaffold(
            backgroundColor: palette.canvas,
            appBar: AppBar(
              backgroundColor: palette.canvas,
              elevation: 0,
              leading: AppBackNavigator(),
              title: Text(
                'Mes informations',
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            body: SafeArea(
              child: state.isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: MyColors.primaryOrange,
                      ),
                    )
                  : state.profile == null
                  ? Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.loadError ??
                                  'Impossible de charger le profil.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.roboto(
                                color: palette.muted,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            PrimaryButton(
                              label: 'Réessayer',
                              onPressed: () => context
                                  .read<ProfileSettingsBloc>()
                                  .add(const ProfileSettingsLoadRequested()),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 32.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              color: palette.surface,
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(color: palette.border),
                            ),
                            child: Row(
                              children: [
                                _fieldIcon(Icons.email_rounded),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Text(
                                    state.profile!.email,
                                    style: GoogleFonts.roboto(
                                      color: palette.text,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                          _sectionTitle('Identité'),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _nameController,
                            inputLabel: 'Nom complet',
                            textLabel: 'Votre nom',
                            letSpace: const [],
                            prefixIcon: _fieldIcon(Icons.person_rounded),
                            errorText: _nameError,
                            msgError: '',
                            onChanged: (_) {
                              if (_nameError != null) {
                                setState(() => _nameError = null);
                              }
                            },
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _usernameController,
                            inputLabel: "Nom d'utilisateur",
                            textLabel: 'jeandupont',
                            prefixIcon: _fieldIcon(Icons.alternate_email),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _bioController,
                            inputLabel: 'Bio',
                            textLabel: 'Quelques mots sur vous',
                            minLines: 2,
                            maxLines: 4,
                            letSpace: const [],
                            prefixIcon: _fieldIcon(Icons.notes_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 8.h),
                          _sectionTitle('Contact'),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _phoneController,
                            inputLabel: 'Téléphone',
                            textLabel: '+225 07 00 00 00',
                            textInputType: TextInputType.phone,
                            prefixIcon: _fieldIcon(Icons.phone_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _phone2Controller,
                            inputLabel: 'Téléphone secondaire',
                            textLabel: '+225 07 00 00 00',
                            textInputType: TextInputType.phone,
                            prefixIcon: _fieldIcon(Icons.phone_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _addressController,
                            inputLabel: 'Adresse',
                            textLabel: 'Votre adresse',
                            letSpace: const [],
                            prefixIcon: _fieldIcon(Icons.home_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _cityController,
                            inputLabel: 'Ville',
                            textLabel: 'Abidjan',
                            letSpace: const [],
                            prefixIcon: _fieldIcon(Icons.location_city_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _countryController,
                            inputLabel: 'Pays',
                            textLabel: 'CI',
                            prefixIcon: _fieldIcon(Icons.flag_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _nationalityController,
                            inputLabel: 'Nationalité',
                            textLabel: 'Ivoirienne',
                            letSpace: const [],
                            prefixIcon: _fieldIcon(Icons.public_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 8.h),
                          _sectionTitle('Vie chrétienne'),
                          _DateField(
                            label: 'Date de naissance',
                            value: _birthDate,
                            enabled: !isBusy,
                            onTap: () => _pickDate(
                              context,
                              initial: _birthDate,
                              onChanged: (date) =>
                                  setState(() => _birthDate = date),
                            ),
                            onClear: _birthDate == null
                                ? null
                                : () => setState(() => _birthDate = null),
                          ),
                          SizedBox(height: 14.h),
                          _DateField(
                            label: 'Date de conversion',
                            value: _conversionDate,
                            enabled: !isBusy,
                            onTap: () => _pickDate(
                              context,
                              initial: _conversionDate,
                              onChanged: (date) =>
                                  setState(() => _conversionDate = date),
                            ),
                            onClear: _conversionDate == null
                                ? null
                                : () => setState(() => _conversionDate = null),
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _churchIdController,
                            inputLabel: "Identifiant de l'église",
                            textLabel: 'UUID de votre église',
                            prefixIcon: _fieldIcon(Icons.church_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 8.h),
                          _sectionTitle('Médias'),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _avatarUrlController,
                            inputLabel: "URL de l'avatar",
                            textLabel: 'https://…',
                            textInputType: TextInputType.url,
                            prefixIcon: _fieldIcon(Icons.image_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 14.h),
                          ProductionFormCustomer(
                            readOnly: isBusy,
                            controller: _coverUrlController,
                            inputLabel: 'URL de la couverture',
                            textLabel: 'https://…',
                            textInputType: TextInputType.url,
                            prefixIcon: _fieldIcon(Icons.photo_rounded),
                            errorText: null,
                            msgError: '',
                          ),
                          SizedBox(height: 24.h),
                          PrimaryButton(
                            label: 'Enregistrer les modifications',
                            isLoading: isBusy,
                            onPressed: isBusy ? null : () => _save(context),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.enabled,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final bool enabled;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(10.r),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.roboto(color: palette.muted, fontSize: 14.sp),
          filled: true,
          fillColor: palette.surface,
          isDense: true,
          contentPadding: EdgeInsets.all(14.sp),
          prefixIcon: Icon(
            Icons.calendar_today_rounded,
            color: MyColors.primaryOrange,
            size: 20.sp,
          ),
          suffixIcon: onClear == null
              ? null
              : IconButton(
                  onPressed: enabled ? onClear : null,
                  icon: Icon(Icons.close_rounded, color: palette.muted),
                ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: palette.border),
            borderRadius: BorderRadius.circular(10.r),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: palette.border),
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: Text(
          value == null
              ? 'Non renseignée'
              : DateFormat('dd/MM/yyyy').format(value!),
          style: GoogleFonts.roboto(
            color: value == null ? palette.muted : palette.text,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
