import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';

import 'features/onboarding/data/data_sources/onboarding_data_source.dart';
import 'features/onboarding/data/repositories/onboarding_repository_implement.dart';
import 'features/onboarding/domain/repositories/onboarding_repository.dart';
import 'features/onboarding/domain/usecases/onboarding_usecase.dart';
import 'features/onboarding/presentation/manager/controller/onboarding_controller.dart';

import 'features/splash/data/data_sources/splash_data_source.dart';
import 'features/splash/data/repositories/splash_repository_implement.dart';
import 'features/splash/domain/repositories/splash_repository.dart';
import 'features/splash/domain/usecases/splash_usecase.dart';
import 'features/splash/presentation/manager/controller/splash_controller.dart';

import 'features/authentication/data/data_sources/authentication_data_source.dart';
import 'features/authentication/data/repositories/authentication_repository_implement.dart';
import 'features/authentication/domain/repositories/authentication_repository.dart';
import 'features/authentication/domain/usecases/authentication_usecase.dart';
import 'features/authentication/presentation/manager/controller/forgot_password_controller.dart';
import 'features/authentication/presentation/manager/controller/reset_password_controller.dart';
import 'features/authentication/presentation/manager/controller/sign_in_controller.dart';
import 'features/authentication/presentation/manager/controller/sign_up_controller.dart';
import 'features/authentication/presentation/manager/controller/verify_controller.dart';

import 'features/bottom_nav/data/data_sources/bottom_nav_data_source.dart';
import 'features/bottom_nav/data/repositories/bottom_nav_repository_implement.dart';
import 'features/bottom_nav/domain/repositories/bottom_nav_repository.dart';
import 'features/bottom_nav/domain/usecases/bottom_nav_usecase.dart';
import 'features/bottom_nav/presentation/manager/controller/bottom_nav_controller.dart';

import 'features/home/data/data_sources/home_data_source.dart';
import 'features/home/data/repositories/home_repository_implement.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/home_usecase.dart';
import 'features/home/presentation/manager/controller/home_controller.dart';

import 'features/location/data/data_sources/location_data_source.dart';
import 'features/location/data/repositories/location_repository_implement.dart';
import 'features/location/domain/repositories/location_repository.dart';
import 'features/location/domain/usecases/location_usecase.dart';
import 'features/location/presentation/manager/controller/location_controller.dart';

import 'features/chat/data/data_sources/chat_data_source.dart';
import 'features/chat/data/repositories/chat_repository_implement.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/usecases/chat_usecase.dart';
import 'features/chat/presentation/manager/controller/chat_controller.dart';


import 'features/profile/data/data_sources/profile_data_source.dart';
import 'features/profile/data/repositories/profile_repository_implement.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/profile_usecase.dart';
import 'features/profile/presentation/manager/controller/profile_controller.dart';

import 'features/notification/data/data_sources/notification_data_source.dart';
import 'features/notification/data/repositories/notification_repository_implement.dart';
import 'features/notification/domain/repositories/notification_repository.dart';
import 'features/notification/domain/usecases/notification_usecase.dart';
import 'features/notification/presentation/manager/controller/notification_controller.dart';

import 'features/create/data/data_sources/create_data_source.dart';
import 'features/create/data/repositories/create_repository_implement.dart';
import 'features/create/domain/repositories/create_repository.dart';
import 'features/create/domain/usecases/create_usecase.dart';
import 'features/create/presentation/manager/controller/create_controller.dart';


final sl = GetIt.instance;

Future<void> init() async {
  _setUpCore();
  await _setUpOnboarding();
  await _setUpSplash();
  await _setUpAuthentication();
  await _setUpBottomNav();
  await _setUpHome();
  await _setUpLocation();
  await _setUpChat();
  await _setUpProfile();
  await _setUpNotification();
  await _setUpCreate();
}

Future<void> initDependencies() async => init();

// Core: Shared resources for all features
void _setUpCore() {
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<Dio>(() => sl<DioClient>().dio);
}


Future<void> _setUpOnboarding() async {
  // Data Sources
  sl.registerLazySingleton<OnboardingDataSource>(
    () => OnboardingDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => OnboardingUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => OnboardingController(sl()));
}

Future<void> _setUpSplash() async {
  // Data Sources
  sl.registerLazySingleton<SplashDataSource>(
    () => SplashDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<SplashRepository>(
    () => SplashRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => SplashUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => SplashController(sl()));
}

Future<void> _setUpAuthentication() async {
  // Data Sources
  sl.registerLazySingleton<AuthenticationDataSource>(
    () => AuthenticationDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => AuthenticationUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => SignInController(sl()));
    sl.registerFactory(() => SignUpController(sl()));
    sl.registerFactory(() => ForgotPasswordController(sl()));
    sl.registerFactory(() => VerifyController(sl()));
    sl.registerFactory(() => ResetPasswordController(sl()));
}

Future<void> _setUpBottomNav() async {
  // Data Sources
  sl.registerLazySingleton<BottomNavDataSource>(
    () => BottomNavDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<BottomNavRepository>(
    () => BottomNavRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => BottomNavUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => BottomNavController(sl()));
}

Future<void> _setUpHome() async {
  // Data Sources
  sl.registerLazySingleton<HomeDataSource>(
    () => HomeDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => HomeUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => HomeController(sl()));
}

Future<void> _setUpLocation() async {
  // Data Sources
  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => LocationUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => LocationController(sl()));
}

Future<void> _setUpChat() async {
  // Data Sources
  sl.registerLazySingleton<ChatDataSource>(
    () => ChatDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ChatUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => ChatController(sl()));
}



Future<void> _setUpProfile() async {
  // Data Sources
  sl.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ProfileUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => ProfileController(sl()));
}

Future<void> _setUpNotification() async {
  // Data Sources
  sl.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => NotificationUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => NotificationController(sl()));
}

Future<void> _setUpCreate() async {
  // Data Sources
  sl.registerLazySingleton<CreateDataSource>(
    () => CreateDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<CreateRepository>(
    () => CreateRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => CreateUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => CreateController(sl()));
}
