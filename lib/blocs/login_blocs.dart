import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:sisolaki/helper/crypto_helper.dart';
import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/helper/local_storage.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';

class LoginBlocs {
  PegawaiPostgresRepo pegawaiRepo = PegawaiPostgresRepo();

  TextEditingController usernameTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
  FocusNode focusNodeUsername = FocusNode();
  FocusNode focusNodePassword = FocusNode();
  bool obscurePassword = false;

  Future<User?> login() async {
    try {
      if(!await this.checkConnectivity()){
        return null;
      }
      String loginPath = "/authenticate";
      String username = this.usernameTextController.text;
      String password = this.passwordTextController.text;

      print("USERNAME : ${username}, PASSWORD : ${password}");
      Response response = await InitRequest.post(loginPath, {
        "username":username,
        "password":password
      }).timeout(Duration(seconds: 7));

      print("SUCCESS");

      if(response.statusCode >= 400){
        //print("WRONG USER/PASS");
        return null;
      }

      print("SUCCESS");
      var decodedBody = jsonDecode(response.body);
      //print("DECODED BODY : ${decodedBody}");
      if(!(decodedBody is Map<String,dynamic>)){
        return null;
      }
      var jwtTokenString = decodedBody["token"] as String;
      //print("JWT Token String : ${jwtTokenString}");

      //try to parse jwtTokenString to User?
      User? authenticatedUser = CryptoHelper.parseFromJwt(jwtTokenString);

      if(authenticatedUser == null){
        return null;
      }

      //IF User not null or said it success, write it to secure storage
      //WRITE TO JWT TOKEN TO SECURE STORAGE
      await LocalStorage.getStorage().write(key:"jwt",value:jwtTokenString);
      return authenticatedUser;
    } catch(err) {
      return null;
    }
  }

  Future<Pegawai?> getPegawaiDetails(String username) async {
    try {
      Pegawai pegawaiDetails = await this.pegawaiRepo.readByUsername(username);
      return pegawaiDetails;
    } catch(err){
      return null;
    }
  }

  Future<bool> checkConnectivity() async {
    Connectivity connectivity = Connectivity();
    var connectivityList = await connectivity.checkConnectivity();
    for(var itemConnect in connectivityList){
      if(itemConnect == ConnectivityResult.wifi){
        return true;
      } else if(itemConnect == ConnectivityResult.mobile){
        return true;
      } else if(itemConnect == ConnectivityResult.vpn){
        return true;
      }
    }
    return false;
  }
}