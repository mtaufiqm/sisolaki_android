import 'package:flutter/material.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';
import 'package:sisolaki/repositories/postgres/pegawai_postgres_repository.dart';
import 'package:sisolaki/repositories/postgres/tim_repo.dart';

class TimDetailBlocs {
  TimRepo timRepo = TimRepo();
  PegawaiPostgresRepo pegawaiRepo = PegawaiPostgresRepo();
  ScrollController scrollController = ScrollController();

  Future<TimWithPegawai> getDetail(String tim) async {
    return this.timRepo.readDetailsByUuid(tim);
  }

  Future<void> deleteTimPegawai(String tim, String pegawai) async {
    return this.timRepo.deleteSpesificTimAndPegawai(tim, pegawai);
  }

  Future<List<Pegawai>> readAllActivePegawai() async {
    return this.pegawaiRepo.readAllByStatus(0);
  }

  Future<void> addPegawaiToSpesificTim(String pegawai, String tim) async {
    return this.timRepo.insertTimToSpesificPegawai(pegawai,TimPegawaiDTO(tim: tim, pegawai: pegawai, tim_role: 1));
  }
}