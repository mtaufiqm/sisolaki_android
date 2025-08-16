import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_data.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_candidate_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_data_repo.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_penilaian_repo.dart';

class DetailsSubMenuBlocs {
  EomPenilaianRepo eomPenilaianRepo = EomPenilaianRepo();
  EomCandidateRepo eomCandidateRepo = EomCandidateRepo();
  EomDataRepo eomDataRepo = EomDataRepo();

  Future<List<EomCandidateDetails>> readAllCandidate(String penilaian) async {
    return this.eomCandidateRepo.readAllDetailsByPenilaian(penilaian);
  }

  Future<void> deleteCandidate(String candidate_uuid) async {
    this.eomCandidateRepo.delete(candidate_uuid);
  }

  Future<EomData> getDataByCandidateUuid(String candidate_uuid) async {
    return await this.eomDataRepo.getByCandidateUuid(candidate_uuid);
  }
}