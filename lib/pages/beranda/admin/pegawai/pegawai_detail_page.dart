import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/pegawai/pegawai_detail_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';

class PegawaiDetailPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  Pegawai selectedPegawai;

  PegawaiDetailPage({
    required this.authUser,
    required this.pegawai,
    required this.selectedPegawai
});

  @override
  State<PegawaiDetailPage> createState() => PegawaiDetailState();
}

class PegawaiDetailState extends State<PegawaiDetailPage> {
  late Future<List<TimPegawai>> listTim;
  late PegawaiDetailBlocs blocs;


  @override
  void initState() {
    super.initState();
    this.blocs = PegawaiDetailBlocs();
    this.listTim = this.blocs.getTimByPegawaiUuid(this.widget.selectedPegawai.uuid!);
  }

  Future<void> onClickEditTim() async {
    try {
      ScrollController scrollController = ScrollController();
      var result = await showModalBottomSheet<String>(
          context: this.context,
          builder: (ctx){
            return Container(
              padding: EdgeInsets.only(bottom: 5.0,top: 10.0),
              child: SizedBox(
                height: MediaQuery.of(this.context).size.height*0.5,
                width: double.maxFinite,
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Pilih Tim")
                          ]
                        ),
                        SizedBox(height: 10.0),
                        FutureBuilder<List<Tim>>(
                            future: this.blocs.getAllTim(),
                            builder: (ctx2,snapshot) {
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
                                    Tim item = snapshot.data!.elementAt(index);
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
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Title + Subtitle
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(child: Text(
                                                    "Tim ${item.title}",
                                                    style: TextStyle(fontSize: 14.0,color: Colors.black87)
                                                )),
                                                Flexible(
                                                    child: TextButton(
                                                        onPressed: () async {
                                                          this.context.pop(item.uuid);
                                                        },
                                                        child: Text("Pilih",style: TextStyle(fontSize: 13.0))
                                                    )
                                                )
                                              ],
                                            ),
                                            const SizedBox(height: 5.0),
                                          ],
                                        ),
                                      ),
                                    );
                                  });
                            }
                        ),
                      ],
                    ),
                  )
                )
              ),
            );
          }
      );
      if(result == null || result.isEmpty){
        return;
      }
      TimPegawaiDTO inputTim = TimPegawaiDTO(
          tim: result!,
          pegawai: this.widget.selectedPegawai.uuid!,
          tim_role: 1
      );
      await this.blocs.insertTimSpesificPegawai(inputTim);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Sukses mengubah tim",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green,));
      this.setState(() {
        this.listTim = this.blocs.getTimByPegawaiUuid(this.widget.selectedPegawai.uuid!);
      });
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content:  Text("Gagal mengubah Tim ${err}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickDeleteTim() async {
    try {
      await this.blocs.deleteTimSpesificPegawai(this.widget.pegawai.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content:  Text("Sukses menghapus Tim",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.listTim = this.blocs.getTimByPegawaiUuid(this.widget.pegawai.uuid!);
      });
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content:  Text("Gagal menghapus Tim ${err}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }


  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            this.context.pop<bool>(false);
          },
          icon: Icon(Icons.arrow_back_ios_new_sharp,color: Colors.black87),
          color: Colors.transparent,
        ),
        title: RichText(
            softWrap: true,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
                text: "${this.widget.selectedPegawai.fullname!}",
                style: TextStyle(
                    color: Colors.black87,
                    fontSize: 20.0
                )
            )
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min ,
              children: [
                SizedBox(height: 15.0),
                Card(
                  elevation: 10.0,
                  shadowColor: Colors.black54,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      spacing: 8.0,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 5.0),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.person,color: Colors.black,size: 50.0),
                            Flexible(
                              child: RichText(
                                  text: TextSpan(
                                      text: "Informasi Pegawai",
                                      style: TextStyle(color: Colors.black,fontSize: 18.0)
                                  )
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 10.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                                padding: const EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                  color: Colors.blue,
                                ),
                                child: RichText(
                                    text: TextSpan(
                                        text: "Nama Lengkap Pegawai",
                                        style: TextStyle(fontSize: 15,color: Colors.white)
                                    )
                                )
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              children: [
                                Flexible(
                                    child: RichText(
                                        text: TextSpan(
                                          text: "${this.widget.selectedPegawai.fullname_with_title}",
                                            style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                        )
                                    )
                                )
                              ]
                            )
                          ]
                        ),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                    color: Colors.blue,
                                  ),
                                  child: RichText(
                                      text: TextSpan(
                                          text: "NIP (16 Digit)",
                                          style: TextStyle(fontSize: 15,color: Colors.white)
                                      )
                                  )
                              ),
                              const SizedBox(height: 8.0),
                              Row(
                                  children: [
                                    Flexible(
                                        child: RichText(
                                            text: TextSpan(
                                                text: "${this.widget.selectedPegawai.nip}",
                                                style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                            )
                                        )
                                    )
                                  ]
                              )
                            ]
                        ),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                    color: Colors.blue,
                                  ),
                                  child: RichText(
                                      text: TextSpan(
                                          text: "NIP BPS (9 Digit)",
                                          style: TextStyle(fontSize: 15,color: Colors.white)
                                      )
                                  )
                              ),
                              const SizedBox(height: 8.0),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Flexible(
                                        child: RichText(
                                            text: TextSpan(
                                                text: "${this.widget.selectedPegawai.old_nip}",
                                                style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                            )
                                        )
                                    )
                                  ]
                              )
                            ]
                        ),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                    color: Colors.blue,
                                  ),
                                  child: RichText(
                                      text: TextSpan(
                                          text: "Email BPS",
                                          style: TextStyle(fontSize: 15,color: Colors.white)
                                      )
                                  )
                              ),
                              const SizedBox(height: 8.0),
                              Row(
                                  children: [
                                    Flexible(
                                        child: RichText(
                                            text: TextSpan(
                                                text: "${this.widget.selectedPegawai.username}",
                                                style: TextStyle(color: Colors.black54,fontSize: 15.0)
                                            )
                                        )
                                    )
                                  ]
                              )
                            ]
                        )
                      ]
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.0,
                ),
                Card(
                  child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 15.0),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.people_outline,color: Colors.black,size: 50.0),
                              Flexible(
                                child: RichText(
                                    text: TextSpan(
                                        text: "Daftar Tim",
                                        style: TextStyle(color: Colors.black,fontSize: 18.0)
                                    )
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 10.0),
                          FutureBuilder<List<TimPegawai>>(
                              future: this.listTim,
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
                                      TimPegawai item = snapshot.data!.elementAt(index);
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
                                                children: [
                                                  Flexible(child: Text(
                                                      "Tim ${item.tim!.title!}",
                                                      style: TextStyle(fontSize: 15.0,color: Colors.black87)
                                                  ))
                                                ],
                                              ),
                                              const SizedBox(height: 5.0),
                                            ],
                                          ),
                                        ),
                                      );
                                    });
                              }
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                  onPressed: () async {
                                    await this.onClickEditTim();
                                  },
                                  padding: EdgeInsets.all(5),
                                  icon: Icon(Icons.edit,color: Colors.white),
                                  iconSize: 20.0,
                                  style: IconButton.styleFrom(backgroundColor: Colors.blue),
                                ),
                                IconButton(
                                  constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                  onPressed: () async {
                                    await this.onClickDeleteTim();
                                  },
                                  padding: EdgeInsets.all(5),
                                  icon: Icon(Icons.delete,color: Colors.white),
                                  iconSize: 20.0,
                                  style: IconButton.styleFrom(backgroundColor: Colors.red),
                                ),
                              ]
                          )
                        ]
                      )
                  ),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}