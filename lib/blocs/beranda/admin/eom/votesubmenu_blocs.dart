import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';

class VoteSubMenuBlocs {
  EomVoteRepo voteRepo = EomVoteRepo();


  Future<List<EomVoteDetails>> readDetailsByPenilaian(String penilaian) async {
    return this.voteRepo.readDetailsByPenilaian(penilaian);
  }
}