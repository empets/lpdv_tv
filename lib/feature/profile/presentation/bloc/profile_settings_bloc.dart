import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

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

class ProfileSettingsPasswordChangeRequested extends ProfileSettingsEvent {
  const ProfileSettingsPasswordChangeRequested(this.request);

  final ChangePasswordRequest request;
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
    on<ProfileSettingsPasswordChangeRequested>(_onPasswordChangeRequested);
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
    emit(
      state.copyWith(isLoading: true, clearLoadError: true),
    );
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
      state.copyWith(
        isSaving: true,
        clearSaveError: true,
        saveSuccess: false,
      ),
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

  Future<void> _onPasswordChangeRequested(
    ProfileSettingsPasswordChangeRequested event,
    Emitter<ProfileSettingsState> emit,
  ) async {
    emit(
      state.copyWith(
        isChangingPassword: true,
        clearPasswordError: true,
        passwordChanged: false,
      ),
    );
    final result = await changePasswordUsecase.call(event.request);
    result.fold(
      (failure) => emit(
        state.copyWith(
          isChangingPassword: false,
          passwordError:
              failure.message ?? 'Impossible de modifier le mot de passe.',
        ),
      ),
      (_) => emit(
        state.copyWith(
          isChangingPassword: false,
          passwordChanged: true,
        ),
      ),
    );
  }

  void _onSaveFeedbackConsumed(
    ProfileSettingsSaveFeedbackConsumed event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(
      state.copyWith(
        saveSuccess: false,
        clearSaveError: true,
      ),
    );
  }

  void _onPasswordFeedbackConsumed(
    ProfileSettingsPasswordFeedbackConsumed event,
    Emitter<ProfileSettingsState> emit,
  ) {
    emit(
      state.copyWith(
        passwordChanged: false,
        clearPasswordError: true,
      ),
    );
  }
}
