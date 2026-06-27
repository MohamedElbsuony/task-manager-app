import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/features/auth/data/datasource/auth_base_datasource.dart';
import 'package:task_manager/features/auth/data/datasource/auth_impl_datasource.dart';
import 'package:task_manager/features/home/data/datasource/home_base_datasource.dart';
import 'package:task_manager/features/home/data/datasource/home_impl_datasource.dart';

void registerDataSources() {
  // Auth Datasource
  sl.registerLazySingleton<AuthBaseDatasource>(() => AuthImplDatasource(sl()));
  sl.registerLazySingleton<HomeBaseDatasource>(() => HomeImplDatasource(sl()));
}
