import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/features/auth/auth.dart';
import 'package:task_manager/features/home/home.dart';

void registerUseCases() {
  // login use case
  sl.registerLazySingleton<LoginBaseUseCases>(
    () => LoginImplUseCase(authBaseRepo: sl()),
  );

  // register use case
  sl.registerLazySingleton<RegisterBaseUseCases>(
    () => RegisterImplUseCase(authBaseRepo: sl()),
  );

  // projects use case
  sl.registerLazySingleton<GetProjectsBaseUseCases>(
    () => GetProjectsImplUseCase(homeBaseRepo: sl()),
  );

  // tasks use case
  sl.registerLazySingleton<GetProjectTasksBaseUseCases>(
    () => GetProjectTasksImplUseCase(homeBaseRepo: sl()),
  );

  // update task use case
  sl.registerLazySingleton<UpdateTaskBaseUseCases>(
    () => UpdateTaskImplUseCase(homeBaseRepo: sl()),
  );

  // add task use case
  sl.registerLazySingleton<AddTaskBaseUseCases>(
    () => AddTaskImplUseCase(homeBaseRepo: sl()),
  );
}
