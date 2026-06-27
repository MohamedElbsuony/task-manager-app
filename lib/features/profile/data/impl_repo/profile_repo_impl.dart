import '../../domain/base_repo/profile_base_repo.dart';
import '../datasource/profile_base_datasource.dart';

class ProfileImplRepo extends ProfileBaseRepo {
  final ProfileBaseDatasource profileBaseDatasource;

  ProfileImplRepo(this.profileBaseDatasource);

  // mason-methods-start

  // mason-methods-end
}
