import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/penilaian360/questions_answer_blocs.dart';
import 'package:sisolaki/helper/init_request2.dart';
import 'package:sisolaki/helper/snackbar_helper.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/eom/penilaian360/penilaian360_answers.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class QuestionsAnswerCcPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  dynamic kuesioner;

  QuestionsAnswerCcPage(this.authUser,this.pegawai, this.kuesioner);
  @override
  State<QuestionsAnswerCcPage> createState() => QuestionsAnswerCcState();
}

class QuestionsAnswerCcState extends State<QuestionsAnswerCcPage> {
  Map<String, int> questionStatus = Map<String, int>();
  bool isSubmit = false;

  @override
  void initState() {
    super.initState();
    var listAnswer = this.widget.kuesioner["answers"] as List<dynamic>;
    listAnswer.forEach((el) {
      this.questionStatus[el["uuid"] as String] = (el["value"] as int);
    });

  }

  Future<void> onSubmitButtonClick() async {
    try {
      this.setState(() {
        this.isSubmit = true;
      });
      //verif is all questions answered
      var isThereNotFilled = this.questionStatus.containsValue(0);
      if(isThereNotFilled == true){
        SnackbarHelper.showError(this.context, "Masih ada field yang kosong");
        return;
      }
      List<Map<String,dynamic>> updateValue = [];
      this.questionStatus.entries.forEach((el) {
        var itemMap = Map<String,dynamic>();
        itemMap["answer_uuid"] = el.key;
        itemMap["value"] = el.value;
        updateValue.add(itemMap);
      });
      //post to server
      var response = await InitRequest2.patch("/api/penilaianccanswer", updateValue);
      InitRequest2.handleError(response);
      this.setState(() {
        this.isSubmit = false;
      });
      this.context.pop<bool>(true);
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: RichText(text:TextSpan(text:"Gagal melakukan submit penilaian ${err}",style: TextStyle(color: Colors.white,fontSize: 15.0))),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
      this.setState(() {
        this.isSubmit = false;
      });
    }
  }

  @override
  Widget? showSubmitButton() {
    return FloatingActionButton(
        onPressed: () async {
          await this.onSubmitButtonClick();
        },
        child: Icon(Icons.send,color: Colors.white),
        backgroundColor: Colors.blue,
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () async {
              this.context.pop<bool>(false);
            },
            icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white)
        ),
        title: RichText(
            text: TextSpan(
              text: this.widget.kuesioner["candidate"]["pegawaiObj"]["fullname"] as String,
              style: TextStyle(color: Colors.white,fontSize: 15.0, fontWeight: FontWeight.bold)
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
          child: Container(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              spacing: 10.0,
              children: [
                SizedBox(height: 20.0),
                SizedBox(
                  height: 30.0,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Penilaian Change Champions",style: TextStyle(fontSize: 18.0))
                      ]
                  ),
                ),
                SizedBox(
                  height: 30.0,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(text: TextSpan(text: "Nama Kandidat : ${this.widget.kuesioner['candidate']['pegawaiObj']['fullname'] as String}",style:  TextStyle(color: Colors.red,fontSize: 15.0,fontWeight: FontWeight.bold)),softWrap: true,overflow: TextOverflow.ellipsis)
                      ]
                  ),
                ),

                Expanded(
                    child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.0),
                        child: Card(
                          elevation: 5.0,
                          shadowColor: Colors.black87,
                          child: Padding(
                              padding: EdgeInsets.all(7.0),
                              child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                          padding: EdgeInsets.symmetric(vertical: 5.0),
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          itemCount: (this.widget.kuesioner["answers"] as List<dynamic>).length,
                                          itemBuilder: (ctx3,index){
                                            var item = (this.widget.kuesioner["answers"] as List<dynamic>).elementAt(index);
                                            return Padding(
                                                padding: EdgeInsets.symmetric(vertical: 7.0),
                                                child: Card(
                                                    shadowColor: Colors.transparent,
                                                    child: Column(
                                                        spacing: 5.0,
                                                        mainAxisSize: MainAxisSize.min ,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Expanded(
                                                                  child: RichText(
                                                                      textAlign: TextAlign.start,
                                                                      text: TextSpan(
                                                                          text: "${item['questionObj']['tag']}. ${item['questionObj']['title']}",
                                                                          style: TextStyle(color:Colors.black87)
                                                                      )
                                                                  )),
                                                            ],
                                                          ),
                                                          StarRating(
                                                            starCount: 10,
                                                            allowHalfRating: false,
                                                            rating: (this.questionStatus[item["uuid"]!]!.toDouble())??0.0,
                                                            onRatingChanged: (value) {
                                                              this.setState(() {
                                                                this.questionStatus[item["uuid"]] = value.toInt();
                                                              });
                                                            },
                                                          )
                                                        ]
                                                    )
                                                )
                                            );
                                          }
                                      )
                                    ]
                                  )
                              )
                          )
                        )
                    )
                ),
                SizedBox(height: 30.0)
              ]
            )
          )
      ),
      floatingActionButton: this.showSubmitButton(),
    );
  }
}