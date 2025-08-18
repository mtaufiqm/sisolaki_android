import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/eom_admin_blocs.dart';
import 'package:sisolaki/helper/datetime_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_status.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/eom/add_penilaian.dart';
import 'package:sisolaki/pages/beranda/admin/eom/eom_item_page.dart';

class EomAdminPage extends StatefulWidget {
  @override
  State<EomAdminPage> createState() => EomAdminState();
}

class EomAdminState extends State<EomAdminPage> {
  EomAdminBlocs adminBlocs = EomAdminBlocs();
  late User authUser;
  late Pegawai pegawai;
  late Future<List<EomPenilaian>> listPenilaian;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.listPenilaian = this.adminBlocs.getAllPenilaian();
    this.authUser = Provider.of<User>(this.context,listen: false);
    this.pegawai = Provider.of<Pegawai>(this.context,listen: false);

  }

  Future<void> onClickItem(EomPenilaian object) async {
    var result = await showDialog<bool>(
        context: context, 
        builder: (ctx) {
          return EomItemPage(this.authUser,this.pegawai,object);
        }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.listPenilaian = this.adminBlocs.getAllPenilaian();
    });
  }
  
  Future<void> onClickDelete(EomPenilaian object) async {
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
                        text: "Hapus Penilaian",
                        style: TextStyle(color: Colors.black87,fontSize: 15.0,fontWeight: FontWeight.bold),
                      )
                  ),
                ),
                titlePadding: EdgeInsets.all(7.0),
                content: Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          child: RichText(
                              text: TextSpan(
                                text: "Yakin ingin menghapus penilaian ini?",
                                style: TextStyle(color: Colors.black87,fontSize: 15.0),
                              )
                          )
                        )
                      ]
                    )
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
      await this.adminBlocs.deletePenilaian(object.uuid!);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Hapus Penilaian Periode ${object.periode}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.setState(() {
        this.listPenilaian = this.adminBlocs.getAllPenilaian();
      });
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal Hapus Penilaian Periode ${object.periode}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
    }
  }

  Future<void> onClickAddButton() async {
    var result = await this.context.push<bool>(
      "/admin_page/add_penilaian",
      extra: {
        "user":this.authUser,
        "pegawai":this.pegawai
      }
    );
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.listPenilaian =  this.adminBlocs.getAllPenilaian();
    });
  }


  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
              padding: EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RichText(
                          text: TextSpan(
                            text: "Daftar Penilaian"
                          )
                      )
                    ]
                  ),
                  SizedBox(height: 10.0),
                  FutureBuilder(
                      future: this.listPenilaian,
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
                            controller: this.adminBlocs.scrollController,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.data!.length,
                            itemBuilder: (ctx3,index){
                              EomPenilaian item = snapshot.data!.elementAt(index);
                              String monthName = monthNameMap[item.periode.split("-")[1]]??"Null";
                              String year = item.periode.split("-")[0];
                              return GestureDetector(
                                  onTap: () async {
                                    await this.onClickItem(item);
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
                                                  "Employee of The Month - ${monthName} ${year}",
                                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                "Periode ${DateFormat('dd-MM-yyyy').format(DateTime.parse(item.start_date))} Sampai ${DateFormat('dd-MM-yyyy').format(DateTime.parse(item.end_date))}",
                                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                  color: Colors.grey[700],
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                  padding: EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                    color: switch(item.status){
                                                      0 => Colors.black87,
                                                      1 => Colors.blue,
                                                      2 => Colors.green,
                                                      _ => Colors.black87
                                                    },
                                                  ),
                                                  child: RichText(
                                                      text: TextSpan(
                                                          text: "Status : ${eomStatusMap[item.status]}",
                                                          style: TextStyle(fontSize: 13,color: Colors.white)
                                                      )
                                                  )
                                              )
                                            ],
                                          ),
                                        ),
                                        // Actions
                                        Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 10.0),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                IconButton(
                                                  onPressed: () async {
                                                    await this.onClickDelete(item);
                                                  },
                                                  icon: Icon(Icons.delete,color: Colors.white,size: 17.0),
                                                  style: TextButton.styleFrom(backgroundColor: Colors.red),
                                                )
                                              ],
                                            )
                                        ),
                                        SizedBox(height: 10.0)
                                      ],
                                    ),
                                  )
                              );
                            }
                        );
                      }
                  )
                ]
              )
          )
      ),
      floatingActionButton: FloatingActionButton(
          heroTag: "add_penilaian",
          onPressed: () async {
            await this.onClickAddButton();
          },
          child: Icon(Icons.add,color: Colors.white),
          backgroundColor: Colors.blue,
      ),
    );
  }
}