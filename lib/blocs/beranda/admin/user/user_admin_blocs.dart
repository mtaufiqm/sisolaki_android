import 'package:flutter/material.dart';
import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/repositories/postgres/user_repo.dart';

class UserAdminBlocs {
  UserRepository userRepo = UserRepository();
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();
  List<UserDetails> allUser = [];

  Future<List<UserDetails>> getAllUser() async {
    return this.userRepo.readAll().then<List<UserDetails>>((value) {
      this.allUser = value;
      return value;
    });
  }

  List<UserDetails> filterUser(List<UserDetails> allUser) {
    String cleanedInput = this.searchController.text.trim().toLowerCase();
    if(cleanedInput.isEmpty){
      return allUser;
    }
    return allUser.where((el){
      if(el.username.toLowerCase().contains(cleanedInput)){
        return true;
      }
      return false;
    }).toList();
  }
}