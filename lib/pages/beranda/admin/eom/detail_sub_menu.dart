import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/detailsubmenu_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_candidate.dart';
import 'package:sisolaki/models/eom/eom_data.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/eom/edit_candidate_data.dart';

class DetailSubMenu extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  DetailSubMenu(this.authUser,this.pegawai,this.penilaian);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return DetailsSubMenuState();
  }
}

class DetailsSubMenuState extends State<DetailSubMenu> {
  ScrollController scrollController = ScrollController();
  late DetailsSubMenuBlocs blocs;
  late Future<List<EomCandidateDetails>> listCandidate;
  late Future<List<VoteResult>> listResult;
  bool onStartLoading = false;
  bool showResult = false;

  @override
  void initState() {
    super.initState();
    this.blocs = DetailsSubMenuBlocs();
    this.listCandidate = this.blocs.readAllCandidate(this.widget.penilaian.uuid!);
  }



  Future<void> onClickStartButton() async {
    try {
      var result = await showDialog<bool>(
          context: this.context,
          builder: (ctx) {
            return AlertDialog(
                title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Konfirmasi",
                        style: TextStyle(color: Colors.black87,fontSize: 15.0,fontWeight: FontWeight.bold),
                      )
                  ),
                ),
                titlePadding: EdgeInsets.all(7.0),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: RichText(
                                      text: TextSpan(
                                        text: "Yakin ingin memulai penilaian?, \n\njika telah dimulai penilaian tidak dapat dikembalikan (hanya dapat di hapus). \n\nPastikan telah memilih Calon Kandidat",
                                        style: TextStyle(color: Colors.black87,fontSize: 15.0),
                                      )
                                  )
                              )
                            ]
                        )
                    )
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () async {
                      this.context.pop(false);
                    },
                    child: Text("Batalkan",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.black87),
                  ),
                  SizedBox(width: 5.0),
                  TextButton(
                    onPressed: () async {
                      this.context.pop(true);
                    },
                    child: Text("Yakin",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.green),
                  )
                ]
            );
          }
      );
      if(result == null || result == false){
        return;
      }
      await this.blocs.startPenilaian(this.widget.penilaian.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Berhasil memulai penilaian",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal Memulai Penilaian ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickDeleteCandidate(EomCandidateDetails item) async {
    try {
      await this.blocs.deleteCandidate(item.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Berhasil menghapus kandidat ${item.pegawai?.p_fullname??''}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));

      this.setState(() {
        this.listCandidate = this.blocs.readAllCandidate(this.widget.penilaian.uuid!);
      });

    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal Menghapus Kandidat",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickEditStartDate() async {
    try {

    } catch(err) {
    }
  }

  Future<void> onClickEditEndDate() async {
    try {

    } catch(err) {
    }
  }
  Widget showAddCandidateButton() {
    if(this.widget.penilaian.status > 0){
      return SizedBox();
    }
    return IconButton(
      onPressed: () async {
        await this.onClickAddCandidate();
      },
      icon: Icon(Icons.add,color: Colors.white),
      style: IconButton.styleFrom(backgroundColor: Colors.blue),
    );
  }

  Widget showDeleteCandidateButton(EomCandidateDetails item) {
    if(this.widget.penilaian.status > 0){
      return SizedBox();
    }
    return IconButton(
      onPressed: () async {
        await this.onClickDeleteCandidate(item);
      },
      icon: Icon(Icons.delete,color: Colors.white,size: 17.0),
      style: TextButton.styleFrom(backgroundColor: Colors.red),
    );
  }

  Widget showStartButton() {
    if(this.widget.penilaian.status != 0){
      return SizedBox();
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
            onPressed: () async {
              await this.onClickStartButton();
            },
            label: Text("Mulai",style: TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(backgroundColor: Colors.green),
            icon: Icon(Icons.not_started,color: Colors.white),
        )
      ]
    );
  }

  Widget showResultCard() {
    if(!this.showResult){
      return SizedBox();
    }
    this.listResult = this.blocs.getResult(this.widget.penilaian.uuid!);
    return FutureBuilder(
        future: this.listResult,
        builder: (ctx,snapshot) {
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
                VoteResult item = snapshot.data!.elementAt(index);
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
                          children: [
                            Text(
                                "${item.candidate.pegawai?.p_fullname_with_title}",
                                style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                            )
                          ],
                        ),
                        SizedBox(height: 5.0),
                        Row(
                            spacing: 5.0,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                    color: Colors.blue,
                                  ),
                                  child: RichText(
                                      text: TextSpan(
                                          text: "Average : ${item.average.toStringAsFixed(3)}",
                                          style: TextStyle(fontSize: 15,color: Colors.white)
                                      )
                                  )
                              )
                            ]
                        ),
                        const SizedBox(height: 5.0),
                      ],
                    ),
                  ),
                );
              });
        });
  }


  Widget showResultButton() {
    if(this.widget.penilaian.status <= 0){
      return SizedBox();
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
            onPressed: () async {
              this.setState(() {
                this.showResult = !this.showResult;
              });
            },
            child: Text("Lihat Hasil",style: TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(backgroundColor: Colors.black87),
        )
      ]
    );
  }

  Widget showEditCandidateButton(EomCandidateDetails candidate){
    return GestureDetector(
      onTap: () async {
        await this.onClickEditCandidateButton(candidate);
      },
      child: Container(
          padding: EdgeInsets.all(5.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            color: Colors.blue,
          ),
          child: Icon(Icons.edit,color: Colors.white,size: 20.0)
      )
    );
  }

  Future<void> onClickEditCandidateButton(EomCandidateDetails candidate) async {
    try {
      var result = await showDialog<bool>(
          context: context,
          builder: (ctx){
            return EditCandidateData(candidate.data!);
          }
      );
      if(result == null || result == false){
        return;
      }
      this.setState(() {
        this.listCandidate = this.blocs.readAllCandidate(this.widget.penilaian.uuid!);
        this.listResult = this.blocs.getResult(this.widget.penilaian.uuid!);
      });
    } catch(err) {

    }
  }

  Future<void> onClickAddCandidate() async {
    var result = await this.context.push<bool>(
        "/admin_page/add_candidate",
        extra: {
          "user":this.widget.authUser,
          "pegawai":this.widget.pegawai,
          "penilaian":this.widget.penilaian
        }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.listCandidate = this.blocs.readAllCandidate(this.widget.penilaian.uuid!);
    });
  }

  @override
  Widget build(BuildContext ctx) {
    String date = this.widget.penilaian.periode+"-01";
    DateTime dateObject = DateTime.parse(date);
    String month = DateFormat("MM").format(dateObject);
    String monthName = monthNameMap[month]??"NULL";
    String year = DateFormat("yyyy").format(dateObject);
    DateTime startDateObject = DateTime.parse(this.widget.penilaian.start_date);
    DateTime endDateObject = DateTime.parse(this.widget.penilaian.end_date);
    String dayOfMonthStart = DateFormat("dd").format(startDateObject);
    String monthStart = monthNameMap[DateFormat("MM").format(startDateObject)]??"?";
    String dayOfMonthEnd = DateFormat("dd").format(endDateObject);
    String monthEnd = monthNameMap[DateFormat("MM").format(endDateObject)]??"?";
    return SafeArea(
        child: SingleChildScrollView(
          controller: this.scrollController,
          child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 20.0),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  const TextSpan(
                                      text: "Employee of the Month"
                                  ),
                                  const TextSpan(
                                    text: "\n"
                                  ),
                                  TextSpan(
                                      text: "Bulan $monthName Tahun $year",
                                      style: TextStyle(fontSize: 16,color: Colors.blue)
                                  )
                                ],
                                style: const TextStyle(fontSize: 18.0,color: Colors.black87)
                              )
                          )
                        ]
                    ),
                    const SizedBox(height: 10.0),
                    Card(
                      shadowColor: Colors.black,
                      color: Colors.white,
                      elevation: 7,
                      child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Column(
                              spacing: 5.0,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        padding: EdgeInsets.all(5.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                          color: Colors.green,
                                        ),
                                        child: RichText(
                                            text: TextSpan(
                                                text: "Tanggal Mulai : ",
                                                style: TextStyle(fontSize: 13,color: Colors.white)
                                            )
                                        )
                                    ),
                                    SizedBox(width: 5.0),
                                    GestureDetector(
                                      onTap: () async {
                                        await this.onClickEditStartDate();
                                      },
                                      child: Container(
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                            color: Colors.blue,
                                          ),
                                          child: Icon(Icons.edit,color: Colors.white,size: 12.0)
                                      ),
                                    )
                                  ],
                                ),
                                RichText(text: TextSpan(text: "$dayOfMonthStart $monthStart",style: TextStyle(color: Colors.black87,fontSize: 14.0))),
                                SizedBox(height: 10.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        padding: EdgeInsets.all(5.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                          color: Colors.green,
                                        ),
                                        child: RichText(
                                            text: TextSpan(
                                                text: "Tanggal Berakhir : ",
                                                style: TextStyle(fontSize: 13,color: Colors.white)
                                            )
                                        )
                                    ),
                                    SizedBox(width: 5.0),
                                    GestureDetector(
                                      onTap: () async {
                                        await this.onClickEditEndDate();
                                      },
                                      child: Container(
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                            color: Colors.blue,
                                          ),
                                          child: Icon(Icons.edit,color: Colors.white,size: 12.0)
                                      ),
                                    )
                                  ],
                                ),
                                RichText(text: TextSpan(text: "$dayOfMonthEnd $monthEnd",style: TextStyle(color: Colors.black87,fontSize: 14.0)))
                              ]
                          )
                      )
                    ),
                    const SizedBox(height: 15.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Divider(),
                        Container(
                            padding: const EdgeInsets.all(5.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(5.0)),
                              color: Colors.blue,
                            ),
                            child: RichText(
                                text: const TextSpan(
                                    text: "Daftar Kandidat",
                                    style: TextStyle(fontSize: 15,color: Colors.white)
                                )
                            )
                        ),
                        const Divider()
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Card(
                        shadowColor: Colors.black,
                        color: Colors.white,
                        elevation: 7,
                        child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                                spacing: 5.0,
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      this.showAddCandidateButton()
                                    ]
                                  ),
                                  const SizedBox(height: 10.0),
                                  FutureBuilder<List<EomCandidateDetails>>(
                                      future: this.listCandidate,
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
                                              EomCandidateDetails item = snapshot.data!.elementAt(index);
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
                                                        children: [
                                                          Text(
                                                              "${item.pegawai?.p_fullname_with_title}",
                                                              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                                          ),
                                                          const SizedBox(height: 4),
                                                          Text(
                                                            "Tim ${item.tim?.tim_title}",
                                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                              color: Colors.grey[700],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 5.0),
                                                      Row(
                                                          spacing: 5.0,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Container(
                                                                padding: const EdgeInsets.all(5.0),
                                                                decoration: BoxDecoration(
                                                                  borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                                  color: Colors.blue,
                                                                ),
                                                                child: RichText(
                                                                    text: TextSpan(
                                                                        text: "CKP : ${item.data!.ckp.roundToDouble()}",
                                                                        style: TextStyle(fontSize: 15,color: Colors.white)
                                                                    )
                                                                )
                                                            ),
                                                            Container(
                                                                padding: const EdgeInsets.all(5.0),
                                                                decoration: BoxDecoration(
                                                                  borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                                  color: Colors.blue,
                                                                ),
                                                                child: RichText(
                                                                    text: TextSpan(
                                                                        text: "KJK : ${item.data!.kjk.roundToDouble()}",
                                                                        style: TextStyle(fontSize: 15,color: Colors.white)
                                                                    )
                                                                )
                                                            )
                                                          ]
                                                      ),
                                                      // Actions
                                                      Padding(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                          child: Row(
                                                            spacing: 5.0,
                                                            mainAxisAlignment: MainAxisAlignment.end,
                                                            children: [
                                                              this.showEditCandidateButton(item),
                                                              this.showDeleteCandidateButton(item)
                                                            ],
                                                          )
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
                    ),
                    SizedBox(height: 10.0),
                    this.showResultButton(),
                    this.showResultCard(),
                    this.showStartButton()
                  ]
              )
          )
        )
    );
  }
}