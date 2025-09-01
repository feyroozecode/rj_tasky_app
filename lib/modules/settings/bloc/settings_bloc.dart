import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../repository/settings_repository.dart';
import '../models/settings_model.dart';

import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _repository;

  SettingsBloc(this._repository) : super(SettingsInitial()) {
    on<LoadSettingsList>(_onLoadSettingsList);
    on<RefreshSettingsList>(_onRefreshSettingsList);
  }

  Future<void> _onLoadSettingsList(
    LoadSettingsList event,
    Emitter<SettingsState> emit,
  ) async {
    emit(SettingsLoading());
    try {
      final items = await _repository.getSettingsList();
      emit(SettingsLoaded(items));
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  Future<void> _onRefreshSettingsList(
    RefreshSettingsList event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      final items = await _repository.getSettingsList();
      emit(SettingsLoaded(items));
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  
}
