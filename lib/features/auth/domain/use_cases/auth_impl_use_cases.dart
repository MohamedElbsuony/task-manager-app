import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/features/auth/domain/base_repo/auth_base_repo.dart';
import 'package:task_manager/features/auth/domain/entities/login_model/login_model_entity.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

import 'auth_base_use_cases.dart';

class AuthImplUseCases extends AuthBaseUseCases {}
   // mason-methods-start
class LoginImplUseCase extends LoginBaseUseCases {

  final AuthBaseRepo authBaseRepo;

  LoginImplUseCase({required this.authBaseRepo});

  @override
  Future<Either<NetworkException, LoginModelEntity>> call(LoginInputs params) async {
    return await authBaseRepo.login(params);
  }
}

class RegisterImplUseCase extends RegisterBaseUseCases {

  final AuthBaseRepo authBaseRepo;

  RegisterImplUseCase({required this.authBaseRepo});

  @override
  Future<Either<NetworkException, LoginModelEntity>> call(RegisterInputs params) async {
    return await authBaseRepo.register(params);
  }
}

// mason-methods-end