import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/localization/language_cubit.dart';
import 'package:task_manager/core/theme/theme_cubit.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:task_manager/features/home/presentation/blocs/bloc/tasks_bloc_bloc.dart';
import 'package:task_manager/features/home/presentation/blocs/projects/projects_bloc.dart';

class BlocProvidersSetup extends StatelessWidget {
  const BlocProvidersSetup({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(create: (_) => sl<ProjectsBloc>()),
        BlocProvider(create: (_) => sl<TasksBlocBloc>()),
        BlocProvider(create: (_) => sl<ThemeCubit>()),
        BlocProvider(create: (_) => sl<LanguageCubit>()),
      ],
      child: child,
    );
  }
}
