part of 'settings_bloc.dart';

enum SettingsStatus {
  loading,
  loaded,
  error,
}

class SettingsState {
  final Settings settings;
  final SettingsStatus status;

  SettingsState(this.settings, this.status);

  SettingsState copyWith(Settings? settings, SettingsStatus? settingsStatus) =>
      SettingsState(
        settings ?? this.settings,
        settingsStatus ?? status,
      );
}
