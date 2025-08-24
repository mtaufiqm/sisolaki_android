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

  @override
  Widget build(BuildContext ctx){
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
                                            text: "Daftar Penilaian 360",
                                            style: TextStyle(fontSize: 18,color: Colors.white)
                                        )
                                    )
                                )
                            )
                          ]
                      ),
                      SizedBox(height: 10.0),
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
                                itemCount: snapshot.data!.length,
                                itemBuilder: (ctx3,index){
                                  EomPenilaian360Grouped item = snapshot.data!.elementAt(index);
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