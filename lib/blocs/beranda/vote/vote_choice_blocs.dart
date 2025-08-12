import 'package:flutter/cupertino.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/repositories/postgres/eom/eom_vote_repo.dart';

class VoteChoiceBlocs {
  EomVoteRepo eomVoteRepo = EomVoteRepo();

  TextEditingController choice1Controller = TextEditingController();
  TextEditingController choice2Controller = TextEditingController();

  VoteChoiceBlocs(EomVoteDetails vote){
    if(vote.choice1 != null){
      this.choice1Controller.text = vote.choice1!.uuid!;
    }
    if(vote.choice2 != null){
      this.choice2Controller.text = vote.choice2!.uuid!;
    }
  }

  Future<EomVote> submitVote(EomVoteDetails inputVote) async {
    EomVote vote = EomVote(
        penilaian: inputVote.uuid!,
        voter: inputVote.voter!.uuid!,
        choice1: this.choice1Controller.text,
        choice2: this.choice2Controller.text,
        is_complete: true
    );
    var response = await eomVoteRepo.updateByPenilaianAndVoterUsername(inputVote.penilaian, inputVote.voter!.username, vote);
    return response;
  }
}