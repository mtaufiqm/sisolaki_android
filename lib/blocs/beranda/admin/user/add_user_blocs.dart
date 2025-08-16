import 'package:flutter/material.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/repositories/postgres/user_repo.dart';

class AddUserBlocs {
  UserRepository userRepo = UserRepository();
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();

  Future<List<UserDetails>> getAllUser() async {
    return this.userRepo.readAll();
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