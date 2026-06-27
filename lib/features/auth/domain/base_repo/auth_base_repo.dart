import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/features/auth/domain/entities/login_model/login_model_entity.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

abstract class AuthBaseRepo {
  // mason-methods-start
Future<Either<NetworkException, LoginModelEntity>> login(LoginInputs params);

Future<Either<NetworkException, LoginModelEntity>> register(RegisterInputs params);
// mason-methods-end
}
