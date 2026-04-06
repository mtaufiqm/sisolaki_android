import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:sisolaki/blocs/beranda/admin/eom/penilaian360submenu_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class Penilaian360SubMenu extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  Penilaian360SubMenu({
    required this.authUser,
    required this.pegawai,
    required this.penilaian
  });

  @override
  State<Penilaian360SubMenu> createState() => Penilaian360SubMenuState();
}

class Penilaian360SubMenuState extends State<Penilaian360SubMenu>{
  late Penilaian360SubMenuBlocs blocs;
  late Future<List<EomPenilaian360Grouped>> list360;


  @override
  void initState() {
    super.initState();
    this.blocs = Penilaian360SubMenuBlocs();
    this.list360 = this.blocs.readByPenilaianGroupedByVoter(this.widget.penilaian.uuid!);
  }

  Future<void> onSearchChanged() async {
    try {
      var result = await this.blocs.filterData();
      this.setState(() {
        this.blocs.list360Viewed = result;
      });
    } catch(err){
    }
  }

  Future<void> onClickExportExcelButton() async {
    try {
      var result = await this.blocs.downloadExcelReport(this.widget.penilaian.uuid!).timeout(Duration(seconds: 7));
      var bytes = result["bytes"] as Uint8List;
      String filename = result["filename"] as String;
      var response = await FilePicker.platform.saveFile(bytes: bytes,fileName: filename);
      if(response == null){
        return;
      }
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses melakukan download file Excel",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal fownload excel file ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  Future<void> onClickExportJSONButton() async {
    try {
      // var result = await this.blocs.downloadExcelReport(this.widget.penilaian.uuid!).timeout(Duration(seconds: 7));
      // var bytes = result["bytes"] as Uint8List;
      // String filename = result["filename"] as String;
      // var response = await FilePicker.platform.saveFile(bytes: bytes,fileName: filename);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Fitur Belum Tersedia",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal fownload excel file ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext ctx){
    return Container(
        child: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 10.0),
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
                                            text: "Daftar Penilaian 360",
                                            style: TextStyle(fontSize: 16,color: Colors.white)
                                        )
                                    )
                                )
                            )
                          ]
                      ),
                      SizedBox(height: 10.0),
                      Container(
                          margin: EdgeInsets.all(5.0),
                          padding: EdgeInsets.all(5.0),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              gradient: LinearGradient(
                                  colors: [
                                    Colors.orange[500]??Colors.orange,
                                    Colors.orange[900]??Colors.orange
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight
                              )
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 3.0,
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0),bottomLeft: Radius.circular(10.0)),
                                      color: Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text("Export",style: TextStyle(color:Colors.white,fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                    ),
                                  )
                              ),
                              Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () async {
                                      await this.onClickExportExcelButton();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0),bottomLeft: Radius.circular(10.0))
                                      ),
                                      child: Center(
                                        child: Text("Excel",style: TextStyle(color:Colors.orange[500],fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                      ),
                                    ),
                                  )
                              ),
                              Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () async {
                                      await this.onClickExportJSONButton();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topRight: Radius.circular(10.0),bottomRight: Radius.circular(10.0)),
                                        color: Colors.white,
                                      ),
                                      child: Center(
                                        child: Text("JSON",style: TextStyle(color:Colors.orange[500],fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                      ),
                                    ),
                                  )
                              ),
                            ],
                          )
                      ),
                      SizedBox(height: 5.0),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: TextField(
                                onChanged: (input) async {
                                  await this.onSearchChanged();
                                },
                                onTapOutside: (ev) async {
                                  this.blocs.searchFocus.unfocus();
                                },
                                focusNode: this.blocs.searchFocus,
                                controller: this.blocs.searchController,
                                style: TextStyle(fontSize: 13.0),
                                decoration: InputDecoration(
                                    label: Text("Cari"),
                                    prefixIcon: Icon(Icons.search,color: Colors.black87),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10.0)
                                    )
                                ),
                              ),
                            )
                          ]
                      ),
                      SizedBox(height: 5.0),
                      Container(
                          margin: EdgeInsets.all(5.0),
                          padding: EdgeInsets.all(5.0),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              gradient: LinearGradient(
                                  colors: [
                                    Colors.blue[500]??Colors.blue,
                                    Colors.blue[900]??Colors.blue
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight
                              )
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 3.0,
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () async {
                                      this.blocs.filter = P360Filter.ALL;
                                      var result = await this.blocs.filterData();
                                      this.setState(() {
                                        this.blocs.list360Viewed = result;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0),bottomLeft: Radius.circular(10.0)),
                                        color: (this.blocs.filter!=P360Filter.ALL)?Colors.white:Colors.blue,
                                      ),
                                      child: Center(
                                        child: Text("All",style: TextStyle(color: (this.blocs.filter==P360Filter.ALL)?Colors.white:Colors.blue[500],fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                      ),
                                    ),
                                  )
                              ),
                              Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () async {
                                      this.blocs.filter = P360Filter.COMPLETED;
                                      var result = await this.blocs.filterData();
                                      this.setState(() {
                                        this.blocs.list360Viewed = result;
                                      });
                                    },
                                    child: Container(
                                      color: (this.blocs.filter!= P360Filter.COMPLETED)?Colors.white:Colors.blue,
                                      child: Center(
                                        child: Text("Selesai",style: TextStyle(color: (this.blocs.filter==P360Filter.COMPLETED)?Colors.white:Colors.blue[500],fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                      ),
                                    ),
                                  )
                              ),
                              Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () async {
                                      this.blocs.filter = P360Filter.NOT_COMPLETED;
                                      var result = await this.blocs.filterData();
                                      this.setState(() {
                                        this.blocs.list360Viewed = result;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topRight: Radius.circular(10.0),bottomRight: Radius.circular(10.0)),
                                        color: (this.blocs.filter!=P360Filter.NOT_COMPLETED)?Colors.white:Colors.blue,
                                      ),
                                      child: Center(
                                        child: Text("Belum",style: TextStyle(color: (this.blocs.filter==P360Filter.NOT_COMPLETED)?Colors.white:Colors.blue[500],fontSize: 14.0,overflow: TextOverflow.ellipsis)),
                                      ),
                                    ),
                                  )
                              ),
                            ],
                          )
                      ),
                      SizedBox(height: 5.0),
                      FutureBuilder<List<EomPenilaian360Grouped>>(
                          future: this.list360,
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
                                itemCount: this.blocs.list360Viewed.length,
                                itemBuilder: (ctx3,index){
                                  EomPenilaian360Grouped item = this.blocs.list360Viewed.elementAt(index);
                                  Pegawai voter = Pegawai.fromJson(item.object);
                                  Color progressColor = Colors.orange;
                                  int total = item.penilaian360.length;
                                  if(total == 0){
                                    progressColor = Colors.blue;
                                  }
                                  int doneCount = 0;
                                  item.penilaian360.forEach((el) {
                                    if(el.is_complete){
                                      doneCount++;
                                    }
                                  });
                                  if(total != 0){
                                    if(doneCount < total){
                                      progressColor = Colors.orange;
                                    }
                                    if(doneCount == total){
                                      progressColor = Colors.green;
                                    }
                                  }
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
                                                    "${voter.fullname_with_title}",
                                                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0),softWrap: true,overflow: TextOverflow.ellipsis,)
                                              ),
                                              Container(
                                                  padding: const EdgeInsets.all(5.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                    color: progressColor,
                                                  ),
                                                  child: RichText(
                                                      text: TextSpan(
                                                          text: "Total ${doneCount}/${total}",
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