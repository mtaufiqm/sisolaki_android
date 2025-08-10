import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sisolaki/blocs/beranda/eom_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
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

  @override
  void initState(){
    super.initState();
    this.eomBlocs = EomBlocs();
    this.eomVote = this.eomBlocs.getDetailsByPenilaianAndVoterUsername(this.widget.penilaian.uuid!, this.widget.authUser.username);
  }

  Future<void> onClickVoteCard(EomVoteDetails vote) async {
    await this.context.push("/eom_vote",extra: {
      "user":this.widget.authUser,
      "pegawai":this.widget.pegawai,
      "penilaian":this.widget.penilaian,
      "vote": vote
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
                                padding: EdgeInsets.all(10.0),
                                child: Center(
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        RichText(
                                            text: TextSpan(
                                                text: "Employee Of The Month Bulan ${monthName} Tahun ${year}",
                                                style: TextStyle(color: Colors.white,fontSize: 18.0)
                                            )
                                        )
                                      ]
                                  ),
                                )
                            )
                        )
                    )
                ),
                SizedBox(height: 20.0),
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