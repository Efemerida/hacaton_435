import 'package:get_it/get_it.dart';
import 'package:history_application/data/api/code_remote_data_source.dart';
import 'package:history_application/data/api/http_client.dart';
import 'package:history_application/data/api/mock/access_code_remote_data_source_mock.dart';
import 'package:history_application/data/api/mock/code_remote_data_source_mock.dart';
import 'package:history_application/data/api/services_remote_data_source.dart';
import 'package:history_application/data/api/session_remote_data_source.dart';
import 'package:history_application/data/api/user_remote_data_source.dart';
import 'package:history_application/data/mapper/excursion_mapper.dart';
import 'package:history_application/data/mapper/session_mapper.dart';
import 'package:history_application/data/repositories/access_repository_impl.dart';
import 'package:history_application/data/repositories/code_repository_impl.dart';
import 'package:history_application/data/repositories/local_access_repository_iml.dart';
import 'package:history_application/data/repositories/services_repository_impl.dart';
import 'package:history_application/data/repositories/session_repository_impl.dart';
import 'package:history_application/data/repositories/user_repository_impl.dart';
import 'package:history_application/domain/repositories/access_repository.dart';
import 'package:history_application/domain/repositories/code_repository.dart';
import 'package:history_application/domain/repositories/local_access_repository.dart';
import 'package:history_application/domain/repositories/services_repository.dart';
import 'package:history_application/domain/repositories/session_repository.dart';
import 'package:history_application/domain/repositories/user_repository.dart';
import 'package:history_application/domain/usecase/access_code_use_case.dart';
import 'package:history_application/domain/usecase/code_use_case.dart';
import 'package:history_application/domain/usecase/services_use_case.dart';
import 'package:history_application/domain/usecase/session_use_case.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';
import 'package:history_application/ui/controllers/access_code_controller.dart';
import 'package:history_application/ui/controllers/code_controller.dart';
import 'package:history_application/ui/controllers/excursions_controller.dart';
import 'package:history_application/ui/controllers/session_controller.dart';

import 'package:logger/logger.dart';

final GetIt serviceLocator = GetIt.instance;

void setup() {

  //Logger
  serviceLocator.registerSingleton<Logger>(Logger(printer: PrettyPrinter()));

  //Client
  serviceLocator.registerLazySingleton(() => HttpClientWithInterceptor());

  //RemoteDataSource
  serviceLocator.registerLazySingleton<ServicesRemoteDataSource>(() => ServicesRemoteDataSource(httpClientWithInterceptor: serviceLocator()));
  serviceLocator.registerLazySingleton<UserRemoteDataSource>(() => UserRemoteDataSource(httpClientWithInterceptor: serviceLocator()));
  serviceLocator.registerLazySingleton(() => CodeRemoteDataSourceMock());
  serviceLocator.registerLazySingleton(() => SessionRemoteDataSource(httpClientWithInterceptor:  serviceLocator()));
  serviceLocator.registerLazySingleton(() => AccessCodeRemoteDataSourceMock());
  serviceLocator.registerLazySingleton(() => CodeRemoteDataSource(httpClientWithInterceptor: serviceLocator()));

  //Mapper
  serviceLocator.registerLazySingleton<ExcursionMapper>(() => ExcursionMapper());
  serviceLocator.registerLazySingleton(() => SessionMapper());



  //Repository
  serviceLocator.registerLazySingleton<ServicesRepository>(() =>
      ServicesRepositoryImpl(
          servicesRemoteDataSource: serviceLocator(),
          excursionMapper: serviceLocator()));

  serviceLocator.registerLazySingleton<UserRepository>(
          () => UserRepositoryImpl(userRemoteDataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<CodeRepository>(
          () => CodeRepositoryImpl(codeRemoteDataSourceMock: serviceLocator()));

  serviceLocator.registerLazySingleton<SessionRepository>(() =>
      SessionRepositoryImpl(
          sessionMapper: serviceLocator(),
          sessionRemoteDataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<LocalAccessRepository>(
          () => LocalAccessRepositoryImpl()
  );

  serviceLocator.registerLazySingleton<AccessRepository>(
          () =>  AccessRepositoryImpl(codeRemoteDataSource: serviceLocator()));

  //mock
  //  serviceLocator.registerLazySingleton<AccessRepository>(
  //        () =>  AccessRepositoryImplMock(accessCodeRemoteDataSourceMock: serviceLocator()));




  //UseCase
  serviceLocator.registerLazySingleton<ServicesUseCase>(() => ServicesUseCase());
  serviceLocator.registerLazySingleton(() => UserUseCase(userRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(() => SessionUseCase(sessionRepository: serviceLocator(),
  userUseCase: serviceLocator()));
  serviceLocator.registerLazySingleton(
          () => CodeUseCase(codeRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(()=>AccessCodeUseCase
    (accessRepository: serviceLocator(), localAccessRepository: serviceLocator()));


  //Controller
  serviceLocator.registerLazySingleton<ServicesController>(() => ServicesController(servicesUseCase: serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => CodeController(codeUseCase: serviceLocator()));

  serviceLocator.registerLazySingleton(() => AccessCodeController(accessCodeUseCase: serviceLocator()));


  serviceLocator.registerLazySingleton(() => SessionController(sessionUseCase: serviceLocator()));

}
