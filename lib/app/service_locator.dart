import 'package:get_it/get_it.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_service.dart';
import '../modules/auth/repository/auth_repository.dart';
import '../modules/auth/bloc/auth_bloc.dart';
import '../modules/home/repository/home_repository.dart';
import '../modules/home/bloc/home_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<ApiService>(() => ApiService(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(sl()));
  sl.registerLazySingleton<HomeRepository>(() => HomeRepository(sl()));

  // Blocs
  sl.registerFactory<AuthBloc>(() => AuthBloc(sl()));
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl()));
}
