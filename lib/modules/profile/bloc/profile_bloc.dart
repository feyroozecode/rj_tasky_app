import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../repository/profile_repository.dart';
import '../models/profile_model.dart';

import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository? _repository;

  ProfileBloc(this._repository) : super(ProfileInitial()) {
    on<LoadProfileList>(_onLoadProfileList);
    on<RefreshProfileList>(_onRefreshProfileList);
  }

  Future<void> _onLoadProfileList(
    LoadProfileList event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final items = await _repository?.getProfileList();
      emit(ProfileLoaded(items ?? []));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onRefreshProfileList(
    RefreshProfileList event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final items = await _repository?.getProfileList();
      emit(ProfileLoaded(items ?? []));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
