import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/formz_model/password_text_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';

import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/change_password_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/get_my_profile_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/update_profile_usecase.dart';

sealed class ProfileSettingsEvent {
  const ProfileSettingsEvent();
}

class ProfileSettingsLoadRequested extends ProfileSettingsEvent {
  const ProfileSettingsLoadRequested();
}

class ProfileSettingsSaveRequested extends ProfileSettingsEvent {
  const ProfileSettingsSaveRequested(this.request);

  final UpdateProfileRequest request;
}

class ProfileSettingsPasswordSubmitted extends ProfileSettingsEvent {
  const ProfileSettingsPasswordSubmitted();
}

class ProfileSettingsCurrentPasswordChanged extends ProfileSettingsEvent {
  const ProfileSettingsCurrentPasswordChanged(this.value);

  final String value;
}

class ProfileSettingsNewPasswordChanged extends ProfileSettingsEvent {
  const ProfileSettingsNewPasswordChanged(this.value);

  final String value;
}

class ProfileSettingsConfirmPasswordChanged extends ProfileSettingsEvent {
  const ProfileSettingsConfirmPasswordChanged(this.value);

  final String value;
}

class ProfileSettingsSaveFeedbackConsumed extends ProfileSettingsEvent {
  const ProfileSettingsSaveFeedbackConsumed();
}

class ProfileSettingsPasswordFeedbackConsumed extends ProfileSettingsEvent {
  const ProfileSettingsPasswordFeedbackConsumed();
}

class ProfileSettingsState extends Equatable {
  const ProfileSettingsState({
    this.profile,
    this.isLoading = false,
    this.loadError,
    this.isSaving = false,
    this.saveError,
    this.saveSuccess = false,
    this.isChangingPassword = false,
    this.passwordError,
    this.passwordChanged = false,
    this.currentPassword = const TextFormz.pure(),
    this.newPassword = const PasswordTextFormz.pure(),
    this.confirmPassword = const TextFormz.pure(),
    this.isPasswordFormValid = false,
  });

  final MyProfile? profile;
  final bool isLoading;
  final String? loadError;
  final bool isSaving;
  final String? saveError;
  final bool saveSuccess;
  final bool isChangingPassword;
  final String? passwordError;
  final bool passwordChanged;
  final TextFormz currentPassword;
  final PasswordTextFormz newPassword;
  final TextFormz confirmPassword;
  final bool isPasswordFormValid;

  ProfileSettingsState copyWith({
    MyProfile? profile,
    bool? isLoading,
    String? loadError,
    bool clearLoadError = false,
    bool? isSaving,
    String? saveError,
    bool clearSaveError = false,
    bool? saveSuccess,
    bool? isChangingPassword,
    String? passwordError,
    bool clearPasswordError = false,
    bool? passwordChanged,
    TextFormz? currentPassword,
    PasswordTextFormz? newPassword,
    TextFormz? confirmPassword,
    bool? isPasswordFormValid,
  }) {
    return ProfileSettingsState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
      loadError: clearLoadError ? null : (loadError ?? this.loadError),
      isSaving: isSaving ?? this.isSaving,
      saveError: clearSaveError ? null : (saveError ?? this.saveError),
      saveSuccess: saveSuccess ?? this.saveSuccess,
      isChangingPassword: isChangingPassword ?? this.isChangingPassword,
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      passwordChanged: passwordChanged ?? this.passwordChanged,
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordFormValid: isPasswordFormValid ?? this.isPasswordFormValid,
    );
  }

  @override
  List<Object?> get props => [
    profile,
    isLoading,
    loadError,
    isSaving,
    saveError,
    saveSuccess,
    isChangingPassword,
    passwordError,
    passwordChanged,
    currentPassword,
    newPassword,
    confirmPassword,
    isPasswordFormValid,
  ];
}

@injectable
class ProfileSettingsBloc
    extends Bloc<ProfileSettingsEvent, ProfileSettingsState> {
  ProfileSettingsBloc({
    required this.getMyProfileUsecase,
    required this.updateProfileUsecase,
    required this.changePasswordUsecase,
  }) : super(const ProfileSettingsState()) {
    on<ProfileSettingsLoadRequested>(_onLoadRequested);
    on<ProfileSettingsSaveRequested>(_onSaveRequested);
    on<ProfileSettingsPasswordSubmitted>(_onPasswordSubmitted);
    on<ProfileSettingsCurrentPasswordChanged>(_onCurrentPasswordChanged);
    on<ProfileSettingsNewPasswordChanged>(_onNewPasswordChanged);
    on<ProfileSettingsConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<ProfileSettingsSaveFeedbackConsumed>(_onSaveFeedbackConsumed);
    on<ProfileSettingsPasswordFeedbackConsumed>(_onPasswordFeedbackConsumed);
  }

  final GetMyProfileUsecase getMyProfileUsecase;
  final UpdateProfileUsecase updateProfileUsecase;
  final ChangePasswordUsecase changePasswordUsecase;

  Future<void> _onLoadRequested(
    ProfileSettingsLoadRequested event,
    Emitter<ProfileSettingsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearLoadError: true));
    final result = await getMyProfileUsecase.call(null);
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoading: false,
          loadError: failure.message ?? 'Impossible de charger le profil.',
        ),
      ),
      (profile) => emit(
        state.copyWith(
          isLoading: false,
          clearLoadError: true,
          profile: profile,
        ),
      ),
    );
  }

  Future<void> _onSaveRequested(
    ProfileSettingsSaveRequested event,
    Emitter<ProfileSettingsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, clearSaveError: true, saveSuccess: false),
    );
    final result = await updateProfileUsecase.call(event.request);
    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            isSaving: false,
            saveError: failure.message ?? 'Impossible de modifier le profil.',
          ),
        );
      },
      (summary) async {
        final refreshed = await getMyProfileUsecase.call(null);
        refreshed.fold(
          (failure) => emit(
            state.copyWith(
              isSaving: false,
              saveSuccess: true,
              profile: state.profile?.copyWith(
                name: summary.name,
                username: summary.username,
                avatarUrl: summary.avatarUrl,
                bio: summary.bio,
              ),
            ),
          ),
          (profile) => emit(
            state.copyWith(
              isSaving: false,
              saveSuccess: true,
              profile: profile,
            ),
          ),
        );
      },
    );
  }

  ProfileSettingsState _validatedPassword(ProfileSettingsState form) {
    return form.copyWith(
      isPasswordFormValid:
          form.currentPassword.isValid &&
          form.newPassword.isValid &&
          form.confirmPassword.isValid &&
          form.confirmPassword.value == form.newPassword.value,
    );
  }

  void _onCurrentPasswordChanged(
    ProfileSettingsCurrentPasswordChanged event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(
      _validatedPassword(
        state.copyWith(
          currentPassword: TextFormz.dirty(event.value),
          clearPasswordError: true,
          passwordChanged: false,
        ),
      ),
    );
  }

  void _onNewPasswordChanged(
    ProfileSettingsNewPasswordChanged event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(
      _validatedPassword(
        state.copyWith(
          newPassword: PasswordTextFormz.dirty(event.value),
          clearPasswordError: true,
          passwordChanged: false,
        ),
      ),
    );
  }

  void _onConfirmPasswordChanged(
    ProfileSettingsConfirmPasswordChanged event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(
      _validatedPassword(
        state.copyWith(
          confirmPassword: TextFormz.dirty(event.value),
          clearPasswordError: true,
          passwordChanged: false,
        ),
      ),
    );
  }

  Future<void> _onPasswordSubmitted(
    ProfileSettingsPasswordSubmitted event,
    Emitter<ProfileSettingsState> emit,
  ) async {
    final current = _validatedPassword(
      state.copyWith(
        currentPassword: TextFormz.dirty(state.currentPassword.value),
        newPassword: PasswordTextFormz.dirty(state.newPassword.value),
        confirmPassword: TextFormz.dirty(state.confirmPassword.value),
        clearPasswordError: true,
        passwordChanged: false,
      ),
    );
    emit(current);
    if (!current.isPasswordFormValid) {
      return;
    }

    emit(current.copyWith(isChangingPassword: true));
    final result = await changePasswordUsecase.call(
      ChangePasswordRequest(
        currentPassword: current.currentPassword.value,
        newPassword: current.newPassword.value,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          isChangingPassword: false,
          passwordError:
              failure.message ?? 'Impossible de modifier le mot de passe.',
        ),
      ),
      (_) => emit(
        state.copyWith(isChangingPassword: false, passwordChanged: true),
      ),
    );
  }

  void _onSaveFeedbackConsumed(
    ProfileSettingsSaveFeedbackConsumed event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(state.copyWith(saveSuccess: false, clearSaveError: true));
  }

  void _onPasswordFeedbackConsumed(
    ProfileSettingsPasswordFeedbackConsumed event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(state.copyWith(passwordChanged: false, clearPasswordError: true));
  }
}
