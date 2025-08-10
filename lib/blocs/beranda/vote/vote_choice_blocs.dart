import 'package:flutter/cupertino.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';

class VoteChoiceBlocs {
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
}