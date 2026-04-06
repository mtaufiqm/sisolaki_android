import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sisolaki/blocs/beranda/eom_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/eom_guide_page.dart';

class EomPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  EomPage(this.authUser,this.pegawai,this.penilaian);


  @override
  State<EomPage> createState() => EomPageState();
}

class EomPageState extends State<EomPage> {
  late EomBlocs eomBlocs;
  late Future<List<EomCandidateDetails>> allCandidate;
  late Future<EomVoteDetails> eomVote;
  late Future<List<EomPenilaian360Details>> eomPenilaian360;

  @override
  void initState(){
    super.initState();
    this.eomBlocs = EomBlocs();
    this.allCandidate = this.eomBlocs.getAllCandidateDetailsByPenilaian(this.widget.penilaian.uuid!);
    this.eomVote = this.eomBlocs.getVoteDetailsByPenilaianAndVoterUsername(this.widget.penilaian.uuid!, this.widget.authUser.username);
    this.eomPenilaian360 = this.eomBlocs.getPenilaian360ByPenilaianAndVoterUsername(this.widget.penilaian.uuid!, this.widget.authUser.username);
  }

  Future<void> onClickVoteCard(EomVoteDetails vote) async {
    var result = await this.context.push<bool>("/eom_vote",extra: {
      "user":this.widget.authUser,
      "pegawai":this.widget.pegawai,
      "penilaian":this.widget.penilaian,
      "vote": vote
    });
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.eomVote = this.eomBlocs.getVoteDetailsByPenilaianAndVoterUsername(this.widget.penilaian.uuid!, this.widget.authUser.username);
    });
  }

  Future<void> onClickPenilaian360Card(List<EomPenilaian360Details> listObject) async {
    var result = await this.context.push<bool>(
        "/eom_penilaian360",
        extra: {
          "user":this.widget.authUser,
          "pegawai":this.widget.pegawai,
          "penilaian":this.widget.penilaian,
          "penilaian360":listObject
        }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.eomPenilaian360 = this.eomBlocs.getPenilaian360ByPenilaianAndVoterUsername(this.widget.penilaian.uuid!, this.widget.authUser.username);
    });
  }

  Future<void> onClickGuideButton() async {
    var result = await showDialog(
        context: this.context,
        builder: (ctx) {
          return EomGuidePage();
        }
    );
  }

  Widget showIsCandidate(bool isCandidate) {
    if(isCandidate == false){
      return SizedBox();
    }
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [
              Colors.red[500]??Colors.red,
              Colors.red[900]??Colors.red
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight
        )
      ),
      margin: EdgeInsets.only(top: 10.0,bottom: 10.0),
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                  child: RichText(
                      text: TextSpan(
                        text: "Anda merupakan Kandidat Employee of the Month Bulan ini",
                        style: TextStyle(fontWeight: FontWeight.bold)
                      )
                  )
              )
            ]
          ),
          SizedBox(height: 5.0),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                    child: RichText(
                        text: TextSpan(
                            text: "Kandidat EoM tidak dapat melakukan penilaian",
                            style: TextStyle(fontSize: 13.0)
                        )
                    )
                )
              ]
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext ctx) {
    String monthName = monthNameMap[DateFormat("MM").format(DateTime.parse(this.widget.penilaian.periode+"-01"))]??"?";
    String year = DateFormat("yyyy").format(DateTime.parse(this.widget.penilaian.periode+"-01"));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(this.context);
            },
            icon: Icon(Icons.arrow_back_ios_new_sharp,color: Colors.black87),
            color: Colors.transparent,
        ),
        title: RichText(
            text: TextSpan(
                text: "EoM ${monthName} ${year}",
                style: TextStyle(
                    color: Colors.black87,
                    fontSize: 16.0
                )
            )
        ),
        centerTitle: true,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.0),
                Card(
                    margin: EdgeInsets.all(0.0),
                    child: Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                colors: [
                                  Colors.blue,
                                  Colors.green,
                                  Colors.orange
                                ]
                            )
                        ),
                        child: SizedBox(
                            height: 100.0,
                            width: double.maxFinite,
                            child: Padding(
                                padding: EdgeInsets.all(14.0),
                                child: Center(
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: RichText(
                                              text: TextSpan(
                                                  text: "Employee of The Month Bulan ${monthName} Tahun ${year}",
                                                  style: TextStyle(color: Colors.white,fontSize: 18.0,fontFamily: "Avocado")
                                              )
                                          ),
                                        )
                                      ]
                                  ),
                                )
                            )
                        )
                    )
                ),
                FutureBuilder<List<EomCandidateDetails>>(
                    future: this.allCandidate,
                    builder: (ctx,snapshot) {
                      if(snapshot.hasError || snapshot.data == null){
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                                height: 17.0,
                                width: 17.0,
                                child: CircularProgressIndicator(
                                    color: Colors.blue,
                                    strokeWidth: 2.0
                                )
                            )
                          ],
                        );
                      }
                      if(snapshot.data!.isEmpty){
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                                child: RichText(
                                    text: TextSpan(
                                      text: "Tidak ada data",
                                      style: TextStyle(color: Colors.blue,fontSize: 13.0)
                                    )
                                )
                            )
                          ]
                        );
                      }
                      List<EomCandidateDetails> listAllCandidate = snapshot.data!;
                      bool isCandidate = false;
                      listAllCandidate.forEach((el) {
                        if(el.pegawai!.p_uuid == this.widget.pegawai.uuid) {
                          isCandidate = true;
                        }
                      });
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 120.0,
                            padding: EdgeInsets.only(top: 10.0,bottom: 10.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: 10.0),
                                  ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: listAllCandidate.length,
                                      itemBuilder: (ctx2, index) {
                                        var item = listAllCandidate.elementAt(index);
                                        return Container(
                                          constraints: BoxConstraints(
                                              maxWidth: MediaQuery.of(this.context).size.width*0.6
                                          ),
                                          padding: EdgeInsets.all(8.0),
                                          margin: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(color: Colors.blue,blurRadius: 2.0)
                                              ],
                                              borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                              gradient: LinearGradient(
                                                  colors: [
                                                    Colors.white,
                                                    Colors.white,
                                                    Colors.white
                                                  ]
                                              )
                                          ),
                                          child: Center(
                                            child: Column(
                                                spacing: 5.0,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Flexible(
                                                          child: Container(
                                                            padding: EdgeInsets.all(5.0),
                                                            decoration: BoxDecoration(
                                                              gradient: LinearGradient(colors: [
                                                                Colors.blue[500]??Colors.blue,
                                                                Colors.blue[900]??Colors.blue
                                                              ]),
                                                              borderRadius: BorderRadius.all(Radius.circular(10.0))
                                                            ),
                                                            child: RichText(
                                                                text: TextSpan(
                                                                  text: "Kandidat ${index+1}",
                                                                  style: TextStyle(color: Colors.white,fontSize: 10)
                                                                )
                                                            ),
                                                          )
                                                      )
                                                    ]
                                                  ),
                                                  Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Flexible(
                                                            child: RichText(
                                                                textAlign: TextAlign.center,
                                                                text: TextSpan(
                                                                  text: "${item.pegawai!.p_fullname_with_title}",
                                                                  style: TextStyle(color: Colors.blue,fontSize: 14.0,fontWeight: FontWeight.bold),
                                                                )
                                                            )
                                                        )
                                                      ]
                                                  ),
                                                  Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Flexible(
                                                            child: RichText(
                                                                text: TextSpan(
                                                                  text: "Tim ${item.tim!.tim_title}",
                                                                  style: TextStyle(color: Colors.black54,fontSize: 12.0),
                                                                )
                                                            )
                                                        )
                                                      ]
                                                  )
                                                ]
                                            ),
                                          ),
                                        );
                                      }
                                  ),
                                  SizedBox(width: 10.0)
                                ],
                              ),
                            ),
                          ),
                          this.showIsCandidate(isCandidate)
                        ],
                      );
                    }
                ),
                SizedBox(height: 10.0),
                Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FutureBuilder<EomVoteDetails>(
                            future: this.eomVote,
                            builder: (ctx2,snapshot){
                              if(snapshot.hasError || snapshot.data == null){
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Flexible(
                                        child: RichText(
                                            text: TextSpan(
                                              text: "Tidak Ada Data. Hubungi Admin"
                                            )
                                        )
                                    )
                                  ]
                                );
                              }

                              var item = snapshot.data!;

                              //if there data
                              return GestureDetector(
                                  onTap: () async {
                                    await this.onClickVoteCard(item);
                                  },
                                  child: Card(
                                    margin: const EdgeInsets.symmetric(vertical: 10),
                                    elevation: 6,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    shadowColor: Colors.blue,
                                    clipBehavior: Clip.antiAlias,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Title + Subtitle
                                        Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                  "Voting Pegawai",
                                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                "Penilaian dari rekan kerja terhadap integritas, etos kerja, dan sikap teladan pegawai yang dinominasikan.",
                                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                  color: Colors.grey[700],
                                                ),
                                              ),
                                              SizedBox(height: 10.0),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(
                                                      padding: EdgeInsets.all(5.0),
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                        color: item.is_complete?Colors.green:Colors.orange,
                                                      ),
                                                      child: RichText(
                                                          text: TextSpan(
                                                              text: "Status : ${item.is_complete?'SUBMIT':'BELUM DIISI'}",
                                                              style: TextStyle(fontSize: 12,color: Colors.white)
                                                          )
                                                      )
                                                  ),
                                                  TextButton(
                                                    onPressed: () async {
                                                      await this.onClickVoteCard(item);
                                                    },
                                                    child: const Text('BUKA',style: TextStyle(color: Colors.black87),),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              );
                            }
                        ),
                        FutureBuilder<List<EomPenilaian360Details>>(
                            future: this.eomPenilaian360,
                            builder: (ctx2,snapshot){
                              if(snapshot.hasError || snapshot.data == null){
                                return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Flexible(
                                          child: RichText(
                                              text: TextSpan(
                                                  text: "Tidak Ada Data. Hubungi Admin"
                                              )
                                          )
                                      )
                                    ]
                                );
                              }

                              var item = snapshot.data!;

                              double progress = 0.0;
                              int complete = 0;
                              item.forEach((el) {
                                if(el.is_complete){
                                  complete++;
                                }
                              });

                              if(item.length == 0){
                                progress = 0.0;
                              } else {
                                progress = (complete.toDouble()/item.length)*100;
                              }

                              //if there data
                              return GestureDetector(
                                  onTap: () async {
                                    await this.onClickPenilaian360Card(item);
                                  },
                                  child: Card(
                                    margin: const EdgeInsets.symmetric(vertical: 10),
                                    elevation: 6,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    shadowColor: Colors.blue,
                                    clipBehavior: Clip.antiAlias,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Title + Subtitle
                                        Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                  "Penilaian 360",
                                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                "Penilaian terhadap sejauh mana pegawai mampu menginternalisasi dan menerapkan nilai-nilai Berorientasi Pelayanan, Akuntabel, Kompeten, Harmonis, Loyal, Adaptif, dan Kolaboratif dalam setiap aspek pelaksanaan tugas, interaksi dengan rekan kerja, atasan, bawahan, serta masyarakat.",
                                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                  color: Colors.grey[700],
                                                ),
                                              ),
                                              SizedBox(height: 10.0),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(
                                                      padding: EdgeInsets.all(5.0),
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                        color: progress == 100.0?Colors.green:Colors.orange,
                                                      ),
                                                      child: RichText(
                                                          text: TextSpan(
                                                              text: "Progress : ${complete}/${item.length}",
                                                              style: TextStyle(fontSize: 12,color: Colors.white)
                                                          )
                                                      )
                                                  ),
                                                  TextButton(
                                                    onPressed: () async {
                                                      await this.onClickPenilaian360Card(item);
                                                    },
                                                    child: const Text('BUKA',style: TextStyle(color: Colors.black87),),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                      child: LinearProgressIndicator(
                                                        value: progress,
                                                        backgroundColor: progress == 100.0?Colors.green:Colors.orange,
                                                      )
                                                  )
                                                ]
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              );
                            }
                        )
                      ]
                    )
                )
              ]
            )
          )
      ),
      floatingActionButton: FloatingActionButton(
          heroTag: "vote_guide",
          onPressed: () async {
            await this.onClickGuideButton();
          },
          child: Icon(Icons.menu_book_rounded,color: Colors.white),
          backgroundColor: Colors.green,
      ),
    );
  }
}