import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/eom_vote_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/vote/vote_choice.dart';

class EomVotePage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;
  EomVoteDetails vote;

  EomVotePage(this.authUser,this.pegawai,this.penilaian,this.vote);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return EomVoteState();
  }
}

class EomVoteState extends State<EomVotePage>{
  late EomVoteBlocs eomVoteBlocs;
  late Future<List<EomCandidateDetails>> listCandidate;

  @override
  void initState() {
    super.initState();
    this.eomVoteBlocs = EomVoteBlocs();
    this.listCandidate = this.eomVoteBlocs.loadAllCandidateByPenilaian(this.widget.penilaian.uuid!);

  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            this.context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new_sharp,color: Colors.white),
          color: Colors.transparent,
        ),
        title: RichText(
            text: TextSpan(
              text: "Voting Pegawai",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0
              )
            )
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Colors.blue,Colors.green,Colors.orange
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight
              )
          ),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 40),
                    Flexible(
                        child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Penjelasan : ",
                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15.0,color: Colors.black87)
                                ),
                                TextSpan(
                                    text: "\nPenilaian dari rekan kerja terhadap integritas, etos kerja, dan sikap teladan pegawai yang dinominasikan.",
                                    style: TextStyle(fontSize: 15.0,color: Colors.black87)
                                )
                              ]
                            )
                        )
                    ),
                    SizedBox(height: 20.0),
                    FutureBuilder<List<EomCandidateDetails>>(
                        future: this.listCandidate,
                        builder: (ctx2, snapshot){
                          if(snapshot.hasError || snapshot.data == null) {
                            return Row(
                              children: [
                                SizedBox(
                                  height: 17.0,
                                  width: 17.0,
                                  child: CircularProgressIndicator(
                                    color: Colors.blue,
                                    strokeWidth: 2.0
                                  )
                                )
                              ]
                            );
                          }

                          var listItem = snapshot.data!;
                          //if there data
                          return VoteChoice(this.widget.vote, listItem);
                        }
                    )
                  ]
                )
            )
          )
      ),
    );
  }
}