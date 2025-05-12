import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/models/settings.dart';
import '../../infrastructure/repositories/settings_repository.dart';

part 'settings_event.dart';

part 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _settingsRepository;

  SettingsBloc(this._settingsRepository)
      : super(SettingsState(Settings(), SettingsStatus.loading)) {
    on<GetSettingsRequested>((event, emit) async {
      final either = await _settingsRepository.getSettings();
      either.fold(
        (l) => emit(state.copyWith(state.settings, SettingsStatus.error)),
        (r) => emit(state.copyWith(r, SettingsStatus.loaded)),
      );
    });
  }
}
