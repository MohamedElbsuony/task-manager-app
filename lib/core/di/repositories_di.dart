import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/features/auth/data/impl_repo/auth_repo_impl.dart';
import 'package:task_manager/features/auth/domain/base_repo/auth_base_repo.dart';
import 'package:task_manager/features/home/data/impl_repo/home_repo_impl.dart';
import 'package:task_manager/features/home/domain/base_repo/home_base_repo.dart';

void registerRepositories() {
  // Auth Repository
  sl.registerLazySingleton<AuthBaseRepo>(() => AuthImplRepo(sl()));
  sl.registerLazySingleton<HomeBaseRepo>(() => HomeImplRepo(sl()));
}
