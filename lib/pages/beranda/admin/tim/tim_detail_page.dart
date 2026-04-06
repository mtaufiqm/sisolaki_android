import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/tim/tim_detail_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/models/pegawai/tim_pegawai.dart';

class TimDetailPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  Tim tim;

  TimDetailPage(this.authUser,this.pegawai,this.tim);

  @override
  State<TimDetailPage> createState() => TimDetailState();
}

class TimDetailState extends State<TimDetailPage> {
  late TimDetailBlocs blocs;
  late Future<TimWithPegawai> timDetails;
  
  @override
  void initState() {
    super.initState();
    this.blocs = TimDetailBlocs();
    this.timDetails = this.blocs.getDetail(this.widget.tim.uuid!);
  }

  @override
  Future<void> onClickDeleteButton(TimPegawai item) async {
    try {
      await this.blocs.deleteTimPegawai(this.widget.tim.uuid!, item.pegawai!.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses menghapus ${item.pegawai?.fullname} dari Tim ${this.widget.tim.title}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.timDetails = this.blocs.getDetail(this.widget.tim.uuid!);
      });
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal menghapus ${item.pegawai?.fullname} dari Tim ${item.tim?.title}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickAddPegawaiButton() async {
    try {
      var pegawaiTim = (await this.timDetails).pegawai;
      var pegawaiTimUuid = pegawaiTim.map((el){
        return el.pegawai!.uuid;
      }).toList();
      var result = await showModalBottomSheet<String>(
          context: this.context,
          builder: (ctx){
            return Container(
                height: MediaQuery.of(this.context).size.height*0.7,
                width: double.maxFinite,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 10.0),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  RichText(text: TextSpan(text: "Daftar Pegawai",style: TextStyle(color: Colors.blue,fontSize: 16.0)))
                                ]
                            ),
                            SizedBox(height: 10.0),
                            FutureBuilder<List<Pegawai>>(
                                future: this.blocs.readAllActivePegawai(),
                                builder: (ctx2,snapshot){
                                  if(snapshot.hasError || snapshot.data == null){
                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: (Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                                          ]
                                      )),
                                    );
                                  }
                                  if(snapshot.data!.isEmpty){
                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: (Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            RichText(text: TextSpan(text: "Tidak ada data",style: TextStyle(color: Colors.black54,fontSize: 13.0)))
                                          ]
                                      )),
                                    );
                                  }
                                  List<Pegawai> filteredPegawai = snapshot.data!.where((el){
                                    if(pegawaiTimUuid.contains(el.uuid!)){
                                      return false;
                                    }
                                    return true;
                                  }).toList();
                                  return ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: filteredPegawai.length,
                                      itemBuilder: (ctx3,index){
                                        var item = filteredPegawai.elementAt(index);
                                        return Container(
                                            margin: const EdgeInsets.all(5.0),
                                            padding: const EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                                color: Colors.white,
                                                boxShadow: [BoxShadow(
                                                    color: Colors.black54,
                                                    blurRadius: 2.0
                                                )]
                                            ),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Flexible(child: RichText(text: TextSpan(text: "${item.fullname_with_title}",style: TextStyle(color: Colors.black87,fontSize: 14.0)))),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      this.context.pop<String>(item.uuid!);
                                                    },
                                                    child: Container(
                                                        decoration: BoxDecoration(
                                                            color: Colors.blue,
                                                            borderRadius: BorderRadius.all(Radius.circular(7.0))
                                                        ),
                                                        padding: const EdgeInsets.all(3.0),
                                                        child: Icon(Icons.ads_click,size: 15.0,color: Colors.white)
                                                    ),
                                                  )
                                                ]
                                            )
                                        );
                                      }
                                  );
                                }
                            )
                          ]
                      )
                  ),
                )
            );
          }
      );
      if(result == null || result.isEmpty){
        return;
      }
      await this.blocs.addPegawaiToSpesificTim(result, this.widget.tim.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses menambahkan pegawai",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.timDetails = this.blocs.getDetail(this.widget.tim.uuid!);
      });
      return;
    } catch(err) {
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal menambahkan Pegawai ${err}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () async {
            this.context.pop<bool>(false);
          },
          icon: Icon(Icons.arrow_back_ios_rounded,color: Colors.white),
          style: IconButton.styleFrom(backgroundColor: Colors.transparent),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Colors.blue,Colors.green,Colors.orange
            ],begin: Alignment.centerLeft,end: Alignment.centerRight)
          ),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            controller: this.blocs.scrollController,
            child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5.0,
                  children: [
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(child: RichText(text: TextSpan(text: "Tim ${this.widget.tim.title}",style: TextStyle(fontSize: 17.0,color: Colors.black87,fontWeight: FontWeight.bold))))
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(child: RichText(text: TextSpan(text: "${this.widget.tim.desc}",style: TextStyle(fontSize: 14.0,color: Colors.black87))))
                      ],
                    ),
                    SizedBox(height: 5.0),
                    FutureBuilder(
                        future: this.timDetails, 
                        builder: (ctx2,snapshot) {
                          if(snapshot.hasError || snapshot.data == null){
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                                ]
                              ),
                            );
                          }
                          var data = snapshot.data!;
                          if(data.pegawai.length == 0){
                            return Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(child: RichText(text: TextSpan(text: "Tidak ada data",style: TextStyle(color: Colors.black54,fontSize: 13.0))))
                                ]
                              ),
                            );
                          }
                          return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: data.pegawai.length,
                              itemBuilder: (ctx3,index){
                                var item = data.pegawai.elementAt(index);
                                int counter = index+1;
                                return Container(
                                  margin: EdgeInsets.only(top: 5.0,bottom: 5.0),
                                  padding: EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(color: Colors.black87,blurRadius: 2.0)
                                    ],
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: Colors.white
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Flexible(
                                              child: RichText(
                                                  text: TextSpan(
                                                      text: "${counter}. ${item.pegawai!.fullname_with_title}",
                                                      style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 14.0,
                                                          fontWeight: FontWeight.bold
                                                      )
                                                  )
                                              )
                                          ),
                                          Flexible(
                                              child: RichText(
                                                  text: TextSpan(
                                                      text: "${item.pegawai!.username}",
                                                      style: TextStyle(
                                                          color: Colors.black45,
                                                          fontSize: 11.0
                                                      )
                                                  )
                                              )
                                          )
                                        ]
                                      ),
                                      Row(
                                        spacing: 5.0,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          GestureDetector(
                                            onTap: () async {
                                              await this.onClickDeleteButton(item);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(2.0),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(colors: [
                                                  Colors.red[500]??Colors.red,
                                                  Colors.red[800]??Colors.red
                                                ]),
                                                borderRadius: BorderRadius.circular(5.0)
                                              ),
                                              child: Icon(Icons.delete,color: Colors.white)
                                            ),
                                          )
                                        ]
                                      )
                                    ],
                                  )
                                );
                              }
                          );
                        })
                  ]
                ),
            ),
          )
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await this.onClickAddPegawaiButton();
          },
          child: Icon(Icons.add,color: Colors.white),
          backgroundColor: Colors.blue,
      ),
    );
  }
}