import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/helper/init_request2.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class ListPenilaianCcPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  Map<String, dynamic> penilaianDetails;

  ListPenilaianCcPage(this.authUser,this.pegawai,this.penilaianDetails);

  @override
  State<StatefulWidget> createState() {
    return ListPenilaianCcPageState();
  }
}


class ListPenilaianCcPageState extends State<ListPenilaianCcPage> {
  ScrollController scrollController = ScrollController();
  late Future<List<Map<String, dynamic>>> listQuestioner;

  @override
  void initState() {
    super.initState();
    this.listQuestioner = this.readAllByPenilaianUuid(this.widget.penilaianDetails["uuid"]).timeout(Duration(seconds: 15));
  }

  Future<List<Map<String, dynamic>>> readAllByPenilaianUuid(String uuid) async {
    try {
      var result = await InitRequest2.get("/api/penilaiancc/${uuid}/questioners");
      InitRequest2.handleError(result);
      var jsonBody = jsonDecode(result.body);
      if(!(jsonBody is List<dynamic>)){
        throw Exception("Invalid JSON Body");
      }
      return jsonBody.cast<Map<String, dynamic>>();
    } catch(err){
      throw Exception("Error Occurred");
    }
  }

  Future<void> onClickItemCard(Map<String, dynamic> object) async {
    var result = await this.context.push<bool>("/penilaiancc/item",extra: {
      "user":this.widget.authUser,
      "pegawai":this.widget.pegawai,
      "kuesioner": object
    });
    if(result == null || result == false){
      return;
    }
    this.setState(() {
      this.listQuestioner = this.readAllByPenilaianUuid(this.widget.penilaianDetails["uuid"]).timeout(Duration(seconds: 15));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () async {
              this.context.pop<bool>(true);
            },
            icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white)
        ),
        title: RichText(
            text: TextSpan(
              text: "Kandidat Change Champions",
              style: TextStyle(color: Colors.white,fontSize: 18.0)
            )
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Colors.blue,Colors.green,Colors.orange
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight
              )
          ),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 30.0),
                    FutureBuilder(
                        future: this.listQuestioner,
                        builder: (ctx, snapshot){
                          if(snapshot.hasError) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Terjadi Kesalahan")
                              ],
                            );
                          }
                          if(snapshot.data == null){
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
                          print("Data Length = ${snapshot.data!.length!}");
                          return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              controller: this.scrollController,
                              itemCount: snapshot.data!.length,
                              itemBuilder: (ctx,index) {
                                var item = snapshot.data!.elementAt(index) as Map<String, dynamic>;
                                var answer = (item["answers"] as List<dynamic>).cast<Map<String,dynamic>>();
                                double totalValue = 0.0;
                                answer.forEach((el) {
                                  totalValue = totalValue + double.parse(el["value"].toString());
                                });
                                double average = 0.0;
                                if(answer.length != 0){
                                  average = totalValue/answer.length.toDouble();
                                }
                                return GestureDetector(
                                    onTap: () async {
                                      await this.onClickItemCard(item);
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
                                                    "${item['candidate']['pegawaiObj']['fullname'] as String}",
                                                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.0)
                                                ),
                                                // const SizedBox(height: 4),
                                                // Text(
                                                //   "Tim ${item.candidate?.tim?.tim_title}",
                                                //   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                //     color: Colors.grey[700],
                                                //   ),
                                                // ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Container(
                                                        padding: EdgeInsets.all(5.0),
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                          color: average != 0.0?Colors.green:Colors.orange,
                                                        ),
                                                        child: RichText(
                                                            text: TextSpan(
                                                                text: "Status ${average != 0.0?'Selesai Dinilai':'Belum Dinilai'}",
                                                                style: TextStyle(fontSize: 12,color: Colors.white)
                                                            )
                                                        )
                                                    ),
                                                    Container(
                                                        padding: EdgeInsets.all(5.0),
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                          color: average != 0.0?Colors.green:Colors.orange,
                                                        ),
                                                        child: RichText(
                                                            text: TextSpan(
                                                                children: [
                                                                  WidgetSpan(
                                                                      child: Icon(
                                                                        Icons.star,
                                                                        color: Colors.white,
                                                                        size: 15.0,
                                                                      )
                                                                  ),
                                                                  TextSpan(
                                                                      text: "Nilai ${average.toStringAsFixed(2)}",
                                                                      style: TextStyle(fontSize: 15.0,color: Colors.white)
                                                                  )
                                                                ]
                                                            )
                                                        )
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
                          );
                        }
                    )
                  ]
                )
            )
          )
      ),
    );
  }
}