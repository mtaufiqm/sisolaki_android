import 'package:flutter/material.dart';
import 'package:sisolaki/blocs/beranda/vote/vote_choice_blocs.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';

class VoteChoice extends StatefulWidget {
  EomVoteDetails vote;
  List<EomCandidateDetails> listCandidate;

  VoteChoice(this.vote,this.listCandidate);

  @override
  State<StatefulWidget> createState() {
    return VoteChoiceState();
  }
}

class VoteChoiceState extends State<VoteChoice> {
  bool isShowChoice2 = false;
  late VoteChoiceBlocs voteChoiceBlocs;

  @override
  void initState(){
    super.initState();
    this.voteChoiceBlocs = VoteChoiceBlocs(this.widget.vote);
  }

  Widget showChoice2() {
    List<EomCandidateDetails> filteredCandidate = this.widget.listCandidate.where((el) {
      if(el.pegawai!.p_uuid != this.voteChoiceBlocs.choice1Controller.text){
        return true;
      }
      return false;
    }).toList();

    if(this.widget.vote.is_complete || this.isShowChoice2) {
      return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Pilihan 2",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                value: this.voteChoiceBlocs.choice2Controller.text.isEmpty?null:this.voteChoiceBlocs.choice2Controller.text,
                icon: const Icon(Icons.arrow_drop_down, size: 28),
                items: filteredCandidate
                    .map((item) => DropdownMenuItem<String>(
                  value: item.pegawai!.p_uuid!,
                  child: RichText(text: TextSpan(text: "${item.pegawai!.p_fullname!} (Tim ${item.tim!.tim_title})",style: TextStyle(color: Colors.black87,fontSize: 15.0))),
                ))
                    .toList(),
                onChanged: this.widget.vote.is_complete? null : (value) {
                  if(value == null){
                    return;
                  }
                  this.setState(() {
                    this.voteChoiceBlocs.choice2Controller.text = value!;
                  });
                }
            )
          ]
      );
    }
    return SizedBox();
  }

  Widget showSubmitData() {
    if(this.widget.vote.is_complete){
      return SizedBox();
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
            onPressed: () async {
              //on submit
            },
            label: Text("Submit",style: TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(backgroundColor: Colors.blue),
        )
      ]
    );
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: "Pilihan 1",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.grey[100],
          ),
          value: this.voteChoiceBlocs.choice1Controller.text.isEmpty?null:this.voteChoiceBlocs.choice1Controller.text,
          icon: const Icon(Icons.arrow_drop_down, size: 28),
          items: this.widget.listCandidate
              .map((item) => DropdownMenuItem<String>(
            value: item.pegawai!.p_uuid!,
            child: RichText(text: TextSpan(text: "${item.pegawai!.p_fullname!} (Tim ${item.tim!.tim_title})",style: TextStyle(color: Colors.black87,fontSize: 15.0))),
          ))
              .toList(),
          onChanged: this.widget.vote.is_complete? null : (value) {
            if(value == null){
              return;
            }
            this.setState(() {
              this.voteChoiceBlocs.choice1Controller.text = value!;
              this.voteChoiceBlocs.choice2Controller.text = "";
              this.isShowChoice2 = true;
            });
          }
        ),
        SizedBox(height: 15.0),
        this.showChoice2(),
        SizedBox(height: 18.0),
        this.showSubmitData()
      ]
    );
  }
}