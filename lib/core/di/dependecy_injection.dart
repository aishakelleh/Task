import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart';

import '../../features/task/data/api/api_service.dart';
import '../../features/task/data/repo/tasks_repo.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // API
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.options = BaseOptions(
      baseUrl: "http://10.0.2.2:3000/api",
      connectTimeout: const Duration(seconds: 500),
      receiveTimeout: const Duration(seconds: 500),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    return dio;
  });
//Api service
  getIt.registerLazySingleton<ApiService>(() => ApiService(
        getIt<Dio>(),
        baseUrl:
            "http://10.0.2.2:3000/api",
      ));
  // repooo
  getIt.registerLazySingleton<TasksRepo>(
      () => TasksRepo(apiService: getIt<ApiService>()));
  //cubit
  getIt.registerFactory<TaskCubit>(() => TaskCubit(getIt<TasksRepo>()));
}
