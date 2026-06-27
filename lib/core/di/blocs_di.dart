import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/localization/language_cubit.dart';
import 'package:task_manager/core/theme/theme_cubit.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:task_manager/features/home/presentation/blocs/bloc/tasks_bloc_bloc.dart';
import 'package:task_manager/features/home/presentation/blocs/projects/projects_bloc.dart';

void registerBlocs() {
  // Auth Bloc
  sl.registerLazySingleton<AuthBloc>(() => AuthBloc(sl(), sl(), sl()));
  sl.registerLazySingleton<ProjectsBloc>(() => ProjectsBloc(sl()));

  // Tasks Bloc
  sl.registerLazySingleton<TasksBlocBloc>(() => TasksBlocBloc(sl(), sl(), sl()));

  // Theme Cubit
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  // Language Cubit
  sl.registerLazySingleton<LanguageCubit>(() => LanguageCubit());
}
