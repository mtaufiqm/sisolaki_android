import 'dart:convert';

import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/models/auth/user.dart';

class UserRepository {
  final String readAllUrl = "/api/user";
  final String getByUsernameUrl = "/api/user/#1";
  final String getRolesByUsernameUrl = "/api/user/#1/roles";

  Future<List<UserDetails>> readAll() async {
    var response = await InitRequest.get(this.readAllUrl);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is List<dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return (jsonBody as List<dynamic>).map((el) {
      return UserDetails.fromJson(el as Map<String,dynamic>);
    }).toList();
  }
  Future<UserDetails> read(String username) async {
    var response = await InitRequest.get(this.readAllUrl);
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    return UserDetails.fromJson(jsonBody as Map<String,dynamic>);
  }
  Future<UserDetails> insert(UserDetails user) async {
    return user;
  }
  Future<void> delete(String username) async {

  }
  Future<UserDetails> update(String username,UserDetails user) async {
    return user;
  }

  Future<List<Role>> getRolesByUsername(String username) async {
    var response = await InitRequest.get(this.getRolesByUsernameUrl.replaceFirst("#1", username));
    InitRequest.handleError(response);
    var jsonBody = jsonDecode(response.body);
    if(!(jsonBody is Map<String,dynamic>)){
      throw Exception("Invalid JSON Body");
    }
    List<dynamic> roles = jsonBody["roles"] as List<dynamic>;
    return roles.map((el) {
      return Role.fromJson(el as Map<String,dynamic>);
    }).toList();

  }
}