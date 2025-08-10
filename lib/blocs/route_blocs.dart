import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:sisolaki/helper/crypto_helper.dart';
import 'package:sisolaki/helper/init_request.dart';
import 'package:sisolaki/helper/local_storage.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';

class RouteBlocs {

  PegawaiPostgresRepo pegawaiPostgresRepo = PegawaiPostgresRepo();

  StreamController<User?> authStream = StreamController<User?>();

  Future<void> checkIsFirstHasLogin() async {
    User? authenticatedUser = await LocalStorage.getUser();
    if(authenticatedUser == null){
      this.authStream.sink.add(null);
    }
    this.authStream.sink.add(authenticatedUser);
  }


  Future<Pegawai> loadPegawaiDetails(User user) async {
    try{
      Pegawai pegawaiDetails = await this.pegawaiPostgresRepo.readByUsername(user.username).timeout(Duration(seconds: 5));
      print("Loaded Again");
      return pegawaiDetails;
    } catch(e){
      throw Exception("Failed to Get Pegawai Details : ${user.username}");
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

  Future<void> logout() async {
    await LocalStorage.logout();
    //if success
    this.authStream.sink.add(null);
  }
}