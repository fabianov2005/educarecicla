import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

// Data Sources
import '../../data/datasources/waste_recognition_remote_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/local_database.dart';
import '../../core/network/dio_client.dart';

// Repositories
import '../../data/repositories/waste_recognition_repository_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/waste_recognition_repository.dart';
import '../../domain/repositories/auth_repository.dart';

// Use Cases
import '../../domain/usecases/recognize_waste.dart';
import '../../domain/usecases/auth/login_user.dart';
import '../../domain/usecases/auth/register_user.dart';
import '../../domain/usecases/auth/get_current_user.dart';

// BLoCs
import '../../presentation/bloc/waste_recognition/waste_recognition_bloc.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Local Data Sources
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: getIt()),
  );

  getIt.registerLazySingleton<LocalDatabase>(
    () => LocalDatabase(),
  );

  // Network
  getIt.registerLazySingleton<Dio>(
    () => DioClient.getInstance(getIt<AuthLocalDataSource>()),
  );

  // Remote Data Sources
  getIt.registerLazySingleton<WasteRecognitionRemoteDataSource>(
    () => WasteRecognitionRemoteDataSourceImpl(dio: getIt()),
  );

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<WasteRecognitionRepository>(
    () => WasteRecognitionRepositoryImpl(
      remoteDataSource: getIt(),
    ),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton(() => RecognizeWaste(getIt()));
  getIt.registerLazySingleton(() => LoginUser(getIt()));
  getIt.registerLazySingleton(() => RegisterUser(getIt()));
  getIt.registerLazySingleton(() => GetCurrentUser(getIt()));

  // BLoCs
  getIt.registerFactory(
    () => WasteRecognitionBloc(recognizeWaste: getIt()),
  );

  getIt.registerFactory(
    () => AuthBloc(
      loginUser: getIt(),
      registerUser: getIt(),
      getCurrentUser: getIt(),
    ),
  );
}
