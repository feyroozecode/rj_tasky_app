import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../repository/home_repository.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _repository;

  HomeBloc(this._repository) : super(HomeInitial()) {
    on<HomeStarted>(_onStarted);
    
  }

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
            final result = await _repository.getDashboardData();
      result.fold(
        (failure) => emit(HomeError(failure.message ?? 'Unknown error')),
        (data) => emit(HomeLoaded(data)),
      );
      
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  
}
