import 'package:flutter/material.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/repositories/postgres/user_repo.dart';

class ChangePasswordBlocs {
  UserRepository userRepo = UserRepository();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController password2Controller = TextEditingController();
  FocusNode passwordNode = FocusNode();
  FocusNode password1Node = FocusNode();

  Future<void> changePasswordOnlyByUsername(String username, UserDetails input) async {
    return this.userRepo.changePasswordOnly(username, input);
  }
}