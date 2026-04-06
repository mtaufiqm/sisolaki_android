import 'package:flutter/material.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_candidate_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/penilaian360/eom_penilaian360_repo.dart';

class EomBlocs {
  EomVoteRepo eomVoteRepo = EomVoteRepo();
  EomPenilaian360Repo eomp360Repo = EomPenilaian360Repo();
  EomCandidateRepo eomCandidateRepo = EomCandidateRepo();
  ScrollController candidateController = ScrollController();

  Future<EomVoteDetails> getVoteDetailsByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    return eomVoteRepo.readDetailsByPenilaianAndVoterUsername(penilaian_uuid, username).timeout(Duration(seconds: 7));
  }

  Future<List<EomPenilaian360Details>> getPenilaian360ByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    return this.eomp360Repo.readDetailsByPenilaianAndVoterUsername(penilaian_uuid, username).timeout(Duration(seconds: 2));
  }

  Future<List<EomCandidateDetails>> getAllCandidateDetailsByPenilaian(String penilaian) async {
    return this.eomCandidateRepo.readAllDetailsByPenilaian(penilaian);
  }
}