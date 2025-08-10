import 'package:flutter/material.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_penilaian_repo.dart';

class BerandaBlocs {
  EomPenilaianRepo eomPenilaianRepo = EomPenilaianRepo();
  ScrollController scrollController = ScrollController();


  Future<List<EomPenilaian>> loadAll() async {
    return await this.eomPenilaianRepo.readAll();
  }
}