import 'package:flutter/material.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/votesubmenu_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class VoteSubMenu extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  VoteSubMenu(this.authUser,this.pegawai,this.penilaian);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return VoteSubMenuState();
  }
}

class VoteSubMenuState extends State<VoteSubMenu>{
  late VoteSubMenuBlocs blocs;
  late Future<List<EomVoteDetails>> listVote;

  @override
  void initState() {
    super.initState();
    this.blocs = VoteSubMenuBlocs();
    this.listVote = this.blocs.readDetailsByPenilaian(this.widget.penilaian.uuid!);
  }

  @override
  Widget build(BuildContext ctx) {
    return Container(
      child: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                        child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                              color: Colors.blue,
                            ),
                            child: RichText(
                                text: TextSpan(
                                    text: "Daftar Voting",
                                    style: TextStyle(fontSize: 18,color: Colors.white)
                                )
                            )
                        )
                    )
                  ]
                ),
                SizedBox(height: 10.0),
                FutureBuilder<List<EomVoteDetails>>(
                    future: this.listVote,
                    builder: (ctx2,snapshot){
                      if(snapshot.hasError || snapshot.data == null){
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                          ],
                        );
                      }
                      if(snapshot.data!.length == 0){
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RichText(
                                text: TextSpan(
                                    text: "Tidak Ada Data",
                                    style: TextStyle(color: Colors.black87,fontSize: 14.0)
                                )
                            )
                          ],
                        );
                      }

                      return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: snapshot.data!.length,
                          itemBuilder: (ctx3,index){
                            EomVoteDetails item = snapshot.data!.elementAt(index);
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              color: Colors.white,
                              clipBehavior: Clip.antiAlias,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Title + Subtitle
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      spacing: 10.0,
                                      children: [
                                        Flexible(
                                            child: Text(
                                            "${item.voter!.fullname_with_title}",
                                            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0),softWrap: true,overflow: TextOverflow.ellipsis,)
                                        ),
                                        Container(
                                            padding: const EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                              color: item.is_complete?Colors.green:Colors.blue,
                                            ),
                                            child: RichText(
                                                text: TextSpan(
                                                    text: "Status : ${item.is_complete?'Sudah diisi':'Belum diisi'}",
                                                    style: TextStyle(fontSize: 15,color: Colors.white)
                                                )
                                            )
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 5.0),
                                  ],
                                ),
                              ),
                            );
                          }
                      );
                    }
                )
              ]
            )
        )
      )
    );
  }
}