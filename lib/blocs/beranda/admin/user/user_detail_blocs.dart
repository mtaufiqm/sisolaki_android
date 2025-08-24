import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/repositories/postgres/user_repo.dart';

class UserDetailBlocs {
  UserRepository userRepo = UserRepository();

  Future<List<Role>> readRolesByUsername(String username) async {
    return this.userRepo.getRolesByUsername(username);
  }

  Future<void> clearRolesByUsername(String username) async {
    return this.userRepo.deleteRolesByUsername(username);
  }

  Future<void> resetPasswordByUsername(String username) async {
    return this.userRepo.resetPassword(username);
  }
}