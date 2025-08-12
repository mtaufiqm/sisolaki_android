import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_candidate_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_penilaian_repo.dart';

class DetailsSubMenuBlocs {
  EomPenilaianRepo eomPenilaianRepo = EomPenilaianRepo();
  EomCandidateRepo eomCandidateRepo = EomCandidateRepo();

  Future<List<EomCandidateDetails>> readAllCandidate(String penilaian) async {
    return this.eomCandidateRepo.readAllDetailsByPenilaian(penilaian);
  }
}