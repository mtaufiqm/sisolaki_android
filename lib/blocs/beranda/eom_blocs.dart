import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';

class EomBlocs {
  EomVoteRepo eomVoteRepo = EomVoteRepo();

  Future<EomVoteDetails> getDetailsByPenilaianAndVoterUsername(String penilaian_uuid, String username) async {
    return eomVoteRepo.readDetailsByPenilaianAndVoterUsername(penilaian_uuid, username);
  }
}