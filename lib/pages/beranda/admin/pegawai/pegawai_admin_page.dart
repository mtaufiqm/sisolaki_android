import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/blocs/beranda/admin/pegawai/pegawai_admin_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/status_pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/pegawai/add_pegawai.dart';

class PegawaiAdminPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return PegawaiAdminState();
  }
}

class PegawaiAdminState extends State<PegawaiAdminPage> {
  late User authUser;
  late Pegawai pegawai;
  late PegawaiAdminBlocs blocs;
  late Future<List<Pegawai>> allPegawai;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.blocs = PegawaiAdminBlocs();
    this.allPegawai = this.blocs.getAllPegawai();
    this.authUser = Provider.of<User>(this.context,listen: false);
    this.pegawai = Provider.of<Pegawai>(this.context,listen: false);
  }

  Future<void> onClickAddPegawai() async {
    var result = await showDialog<bool>(
        context: this.context,
        builder: (ctx) {
          return AddPegawai();
        }
    );
    if(result == null || result == false){
      return;
    }
    this.allPegawai = this.blocs.getAllPegawai();
  }

  Future<void> onClickDeletePegawai(Pegawai selectedPegawai) async {
    ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("There is no implementations",style: TextStyle(color: Colors.white)),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
  }
  Future<void> onClickEditStatusPegawai(Pegawai pegawai) async {
    try {
      var result = await showDialog<int>(
          context: this.context,
          builder: (ctx) {
            return AlertDialog(
                title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Konfirmasi Perubahan Status Pegawai",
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
                                        text: "Pilih Status Pegawai ${pegawai.fullname_with_title} saat ini",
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
                      this.context.pop<int>(0);
                    },
                    child: Text("Aktif",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.blue),
                  ),
                  SizedBox(width: 5.0),
                  TextButton(
                    onPressed: () async {
                      this.context.pop(1);
                    },
                    child: Text("Pensiun",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  SizedBox(width: 5.0),
                  TextButton(
                    onPressed: () async {
                      this.context.pop(2);
                    },
                    child: Text("Pindah",style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(backgroundColor: Colors.blue),
                  )
                ]
            );
          }
      );
      if(result == null){
        return;
      }
      //need implementation
      await this.blocs.setStatusPegawaiByPegawaiUuid(pegawai.uuid!, result);
      this.setState(() {
        this.allPegawai = this.blocs.getAllPegawai();
      });

      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Sukses mengubah Status",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green,));
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Gagal mengubah Status Pegawai",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red,));
    }
  }

  Future<void> onClickEditPegawai(Pegawai pegawai) async {
    await this.context.push(
      "/admin_page/pegawai_detail",
      extra: {
        "user":this.authUser,
        "pegawai":this.pegawai,
        "selected_pegawai":pegawai
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
              controller: this.blocs.scrollController,
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 25.0,
                    ),
                    Padding(
                        padding: EdgeInsets.all(15.0),
                        child: FutureBuilder<List<Pegawai>>(
                            future: this.allPegawai,
                            builder: (ctx,snapshot) {
                              if(snapshot.hasError || snapshot.data == null) {
                                return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                                    ]
                                );
                              }
                              if(snapshot.data!.isEmpty){
                                return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Tidak Ada Data")
                                    ]
                                );
                              }
                              return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        RichText(text: TextSpan(text: "Daftar Pegawai",style: TextStyle(color: Colors.black87,fontSize: 19.0)))
                                      ]
                                    ),
                                    SizedBox(height: 10.0),
                                    TextField(
                                      controller: this.blocs.searchController,
                                      decoration: InputDecoration(
                                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                                          prefixIcon: Icon(Icons.search,color: Colors.blue)
                                      ),
                                      onChanged: (val) {
                                        var result = this.blocs.filterPegawai(snapshot.data!);
                                        this.setState(() {
                                          this.blocs.allPegawai = result;
                                        });
                                      },
                                    ),
                                    SizedBox(height: 10.0),
                                    ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: this.blocs.allPegawai.length,
                                        itemBuilder: (ctx2,index){
                                          var item = this.blocs.allPegawai.elementAt(index);
                                          return ListTile(
                                            title: Text("${item.fullname}"),
                                            subtitle: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text("Status : ${mapStatusPegawai[item.status_pegawai]??'?'}"),
                                                SizedBox(width: 10.0),
                                                GestureDetector(
                                                  onTap: () async {
                                                    await this.onClickEditStatusPegawai(item);
                                                  },
                                                  child: Icon(Icons.edit,color: Colors.blue,size: 17.0)
                                                )
                                              ]
                                            ),
                                            trailing: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  IconButton(
                                                    constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                                    onPressed: () async {
                                                      await this.onClickEditPegawai(item);
                                                    },
                                                    padding: EdgeInsets.all(5),
                                                    icon: Icon(Icons.edit,color: Colors.white),
                                                    iconSize: 20.0,
                                                    style: IconButton.styleFrom(backgroundColor: Colors.blue),
                                                  ),
                                                  IconButton(
                                                    constraints: BoxConstraints(maxHeight: 30.0,maxWidth: 30.0),
                                                    onPressed: () async {
                                                      await this.onClickDeletePegawai(item);
                                                    },
                                                    padding: EdgeInsets.all(5),
                                                    icon: Icon(Icons.delete,color: Colors.white),
                                                    iconSize: 20.0,
                                                    style: IconButton.styleFrom(backgroundColor: Colors.red),
                                                  ),
                                                ]
                                            ),
                                          );
                                        }
                                    )
                                  ]
                              );
                            }
                        )
                    ),
                  ]
              )
          )
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "add_pegawai",
        onPressed: () async {
          await this.onClickAddPegawai();
        },
        child: Icon(Icons.add,color: Colors.white),
        backgroundColor: Colors.blue,
      ),
    );
  }
}