import 'package:flutter/material.dart';
import 'package:sisolaki/helper/local_storage.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';

class AppBlocs {
  PegawaiPostgresRepo pegawaiPostgresRepo = PegawaiPostgresRepo();

  AppBlocs() {}

  Future<User?> checkUserInLocal() async {
    return await LocalStorage.getUser();
  }

  Future<Pegawai?> getPegawaiDetails(String username) async {
    try {
      Pegawai pegawaiDetails = await this.pegawaiPostgresRepo.readByUsername(username).timeout(Duration(seconds: 7));
      return pegawaiDetails;
    } catch(err){
      return null;
    }
  }
}