import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../feature/auth/data/data_sources/auth_remote_data_source.dart';
import '../feature/auth/data/repository/auth_repository_impl.dart';
import '../feature/auth/domain/repositories/auth_repository.dart';
import '../feature/auth/domain/use_cases/login_use_case.dart';
import '../feature/auth/presentation/bloc/auth_bloc.dart';
import '../feature/favorites/presentation/bloc/favorites_bloc.dart';
import 'bloc/connectivity_cubit.dart';
import 'bloc/locale_cubit.dart';
import 'bloc/theme_cubit.dart';
import 'client.dart';
import 'interceptor.dart';
import 'services/storage_service.dart';
import '../feature/quotes/data/data_sources/quotes_remote_data_source.dart';
import '../feature/quotes/data/repositories/quotes_repository_impl.dart';
import '../feature/quotes/domain/repositories/quotes_repository.dart';
import '../feature/quotes/domain/use_cases/get_quote_by_id_use_case.dart';
import '../feature/quotes/domain/use_cases/get_quotes_use_case.dart';
import '../feature/quotes/domain/use_cases/get_random_quote_use_case.dart';
import '../feature/quotes/presentation/bloc/quotes_bloc.dart';

final sl = GetIt.instance; // sl: Service Locator

Future<void> init() async {
  // --- Core & Services ---
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  const secureStorage = FlutterSecureStorage();
  sl.registerLazySingleton(() => secureStorage);

  sl.registerLazySingleton(() => StorageService(
    prefs: sl(),
    secureStorage: sl()
  ));

  sl.registerLazySingleton(() => AuthInterceptor(secureStorage: sl()));

  sl.registerLazySingleton(() => ApiClient(interceptor: sl()));

  // --- Global Cubits ---
  sl.registerLazySingleton(() => LocaleCubit(sl()));
  sl.registerLazySingleton(() => ThemeCubit(sl()));
  sl.registerLazySingleton(() => ConnectivityCubit());
  sl.registerFactory(() => AuthBloc(loginUseCase: sl()));
  sl.registerLazySingleton(() => FavoritesBloc(sl()));
  sl.registerFactory(() => QuotesBloc(
    getRandomQuoteUseCase: sl(),
    getQuotesUseCase: sl(),
    getQuoteByIdUseCase: sl(),
  ));

  // --- Auth Feature ---

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(repo: sl()));

  // --- Quotes Feature ---

  // Data Sources
  sl.registerLazySingleton<QuotesRemoteDataSource>(
    () => QuotesRemoteDataSourceImpl(client: sl()),
  );

  // Repositories
  sl.registerLazySingleton<QuotesRepository>(
    () => QuotesRepositoryImpl(remote: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetRandomQuoteUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetQuotesUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetQuoteByIdUseCase(repository: sl()));
}
