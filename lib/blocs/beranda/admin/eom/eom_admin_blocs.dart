import 'package:flutter/material.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_penilaian_repo.dart';

class EomAdminBlocs {
  EomPenilaianRepo penilaianRepo = EomPenilaianRepo();
  ScrollController scrollController = ScrollController();


  Future<List<EomPenilaian>> getAllPenilaian() async {
    return this.penilaianRepo.readAll();
  }

  Future<void> deletePenilaian(String uuid) async {
    return this.penilaianRepo.delete(uuid);
  }
}