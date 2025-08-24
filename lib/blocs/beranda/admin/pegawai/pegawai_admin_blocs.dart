import 'package:flutter/material.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';

class PegawaiAdminBlocs {
  PegawaiPostgresRepo pegawaiRepo = PegawaiPostgresRepo();
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();
  List<Pegawai> allPegawai = [];

  Future<List<Pegawai>> getAllPegawai() async {
    return this.pegawaiRepo.readAll().then<List<Pegawai>>((value) {
      this.allPegawai = value;
      return value;
    });
  }

  List<Pegawai> filterPegawai(List<Pegawai> allPegawai) {
    String cleanedInput = this.searchController.text.trim().toLowerCase();
    if(cleanedInput.isEmpty){
      return allPegawai;
    }
    return allPegawai.where((el){
      if(el.fullname!.toLowerCase().contains(cleanedInput) || el.fullname_with_title!.toLowerCase().contains(cleanedInput)){
        return true;
      }
      return false;
    }).toList();
  }

  Future<Pegawai> setStatusPegawaiByPegawaiUuid(String pegawai, int status) async {
    return this.pegawaiRepo.setStatusPegawaiByUuid(pegawai, status);
  }
}