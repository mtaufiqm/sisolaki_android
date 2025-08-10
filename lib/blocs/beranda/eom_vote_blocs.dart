import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_candidate_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';

class EomVoteBlocs {
  EomCandidateRepo eomCandidateRepo = EomCandidateRepo();


  Future<List<EomCandidateDetails>> loadAllCandidateByPenilaian(String penilaian_uuid) async {
    return eomCandidateRepo.readAllDetailsByPenilaian(penilaian_uuid);
  }
}