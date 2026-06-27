 

import 'package:task_manager/core/utils/use_case_base.dart';
import 'package:task_manager/features/auth/domain/entities/login_model/login_model_entity.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

abstract class AuthBaseUseCases {
  
}
   // mason-methods-start
abstract class LoginBaseUseCases implements BaseUseCases<LoginModelEntity, LoginInputs> {}

abstract class RegisterBaseUseCases implements BaseUseCases<LoginModelEntity, RegisterInputs> {}
// mason-methods-end