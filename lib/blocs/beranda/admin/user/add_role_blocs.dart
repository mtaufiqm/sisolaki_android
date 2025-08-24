import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/repositories/postgres/user_repo.dart';

class AddRoleBlocs {
  UserRepository userRepository = UserRepository();

  Future<List<Role>> readAllRole() async {
    return this.userRepository.readAllRoles();
  }

  Future<void> insertNewRoleForUser(String username, Role role) async {
    return this.userRepository.insertNewRoleForUser(username, role);
  }
}