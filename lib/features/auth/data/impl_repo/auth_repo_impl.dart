import '../../domain/base_repo/auth_base_repo.dart';
import '../datasource/auth_base_datasource.dart';

class AuthImplRepo extends AuthBaseRepo {
  final AuthBaseDatasource authBaseDatasource;

  AuthImplRepo(this.authBaseDatasource);

  // mason-methods-start

  // mason-methods-end
}
