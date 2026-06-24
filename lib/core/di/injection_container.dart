import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:task_manager/core/di/blocs_di.dart';
import 'package:task_manager/core/di/data_sources_di.dart';
import 'package:task_manager/core/di/register_external.dart';
import 'package:task_manager/core/di/repositories_di.dart';
import 'package:task_manager/core/di/use_cases_di.dart';

final sl = GetIt.instance;

Future<void> setupDI() async {
  await registerExternal();
  registerDataSources();
  registerRepositories();
  registerUseCases();
  registerBlocs();
}
