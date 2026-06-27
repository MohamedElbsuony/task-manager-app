import 'package:task_manager/features/auth/data/models/login_model/login_model.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

abstract class AuthBaseDatasource {
   // mason-methods-start
Future<LoginModel> login(LoginInputs params);

Future<LoginModel> register(RegisterInputs params);
// mason-methods-end
}
