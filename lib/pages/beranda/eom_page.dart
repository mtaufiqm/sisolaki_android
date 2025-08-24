import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sisolaki/blocs/beranda/eom_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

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
  late Future<EomVoteDetails> eomVote;
  late Future<List<EomPenilaian360Details>> eomPenilaian360;

  @override
  void initState(){
    super.initState();
    this.eomBlocs = EomBlocs();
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
                                                  style: TextStyle(color: Colors.white,fontSize: 18.0)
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
      )
    );
  }
}