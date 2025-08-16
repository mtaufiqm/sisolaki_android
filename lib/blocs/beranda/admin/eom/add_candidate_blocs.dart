import 'package:flutter/cupertino.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_candidate_repo.dart';
import 'package:sisolaki/repositories/postgres/tim_repo.dart';

class AddCandidateBlocs {
  TextEditingController kjk = TextEditingController();
  TextEditingController ckp = TextEditingController();
  TimRepo timRepo = TimRepo();
  EomCandidateRepo candidateRepo = EomCandidateRepo();

  Future<List<Tim>> getAll() async {
    return this.timRepo.readAll();
  }

  Future<TimWithPegawai> getTimWithPegawai(String tim_uuid) async {
    return this.timRepo.readDetailsByUuid(tim_uuid);
  }

  Future<EomCandidateWithData> createCandidate(String penilaian, EomCandidateWithData object) async {
    return this.candidateRepo.create(penilaian, object);
  }
}