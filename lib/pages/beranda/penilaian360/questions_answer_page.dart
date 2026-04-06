import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/penilaian360/questions_answer_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/eom/penilaian360/penilaian360_answers.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class QuestionsAnswerPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;
  EomPenilaian360Details penilaian360;

  QuestionsAnswerPage(this.authUser,this.pegawai,this.penilaian,this.penilaian360);

  @override
  State<QuestionsAnswerPage> createState() => QuestionsAnswerState();
}

class QuestionsAnswerState extends State<QuestionsAnswerPage> {
  late QuesionsAnswerBlocs blocs;
  late Future<Penilaian360WithQuestions> questions_answer;
  bool isSubmit = false;

  @override
  void initState() {
    super.initState();
    this.blocs = QuesionsAnswerBlocs();
    this.questions_answer = this.blocs.getQuestionsAnswerByPenilaian360Uuid(this.widget.penilaian360.uuid!);
  }

  Future<void> onSubmitButtonClick() async {
    try {
      this.setState(() {
        this.isSubmit = true;
      });
      //verif is all questions answered
      var allQuestionsAnswer = (await this.questions_answer).questions_answer;
      var notAnswered = allQuestionsAnswer.where((el) {
        if(el.answer == null){
          return true;
        }
        return false;
      }).toList();
      if(notAnswered.length > 0){
        ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: RichText(text:TextSpan(text:"Pertanyaan ${notAnswered.map((el) { return el.tag; }).toList().join(', ')} belum terisi!",style: TextStyle(color: Colors.white,fontSize: 15.0))),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
      }
      var result = await this.blocs.submitAnswers(this.widget.penilaian360.uuid!, allQuestionsAnswer.map((el) {
        return el.answer!;
      }).toList());
      this.setState(() {
        this.isSubmit = false;
        this.widget.penilaian360.value = result.penilaian360.value;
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
    if(this.widget.penilaian360.is_complete == true){
      return null;
    }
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
              text: this.widget.penilaian360.candidate?.pegawai?.p_fullname,
              style: TextStyle(color: Colors.white,fontSize: 15.0)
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
                        Text("Penilaian 360",style: TextStyle(fontSize: 18.0))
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
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: RichText(
                                                    text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                              text: "Penjelasan : ",
                                                              style: TextStyle(color: Colors.black87,fontWeight: FontWeight.bold)
                                                          ),
                                                          TextSpan(
                                                              text: "Penilaian terhadap sejauh mana pegawai mampu menginternalisasi dan menerapkan nilai-nilai Berorientasi Pelayanan, Akuntabel, Kompeten, Harmonis, Loyal, Adaptif, dan Kolaboratif dalam setiap aspek pelaksanaan tugas, interaksi dengan rekan kerja, atasan, bawahan, serta masyarakat."
                                                          )
                                                        ],
                                                        style: TextStyle(color: Colors.black54,fontSize: 13.0)
                                                    )
                                                ),
                                              )
                                          ),
                                          Divider(color: Colors.black87,thickness: 2.0),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              RichText(
                                                  text: TextSpan(
                                                    text: "Deskripsi Pilihan",
                                                    style: TextStyle(color: Colors.black87,fontWeight: FontWeight.bold)
                                                  )
                                              )
                                            ]
                                          ),
                                          SizedBox(height: 5.0),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 1,
                                                  rating: 1,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Sangat Tidak Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 2,
                                                  rating: 2,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Tidak Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 3,
                                                  rating: 3,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Agak Tidak Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 4,
                                                  rating: 4,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Agak Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 5,
                                                  rating: 5,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                StarRating(
                                                  starCount: 6,
                                                  rating: 6,
                                                  onRatingChanged: null,
                                                ),
                                                RichText(
                                                    text: TextSpan(
                                                        text: " : Sangat Setuju",
                                                        style: TextStyle(color: Colors.black87,fontSize: 13.0)
                                                    )
                                                )
                                              ]
                                          )
                                        ]
                                      ),
                                      Divider(color: Colors.black87,thickness: 2.0),
                                      FutureBuilder(
                                          future: this.questions_answer,
                                          builder: (ctx2, snapshot){
                                            if(snapshot.hasError || snapshot.data == null){
                                              return Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    height: 17.0,
                                                    width: 17.0,
                                                    child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0)
                                                  )
                                                ]
                                              );
                                            }
                                            var data = snapshot.data!;
                                            return ListView.builder(
                                                padding: EdgeInsets.symmetric(vertical: 5.0),
                                                shrinkWrap: true,
                                                physics: NeverScrollableScrollPhysics(),
                                                itemCount: snapshot.data!.questions_answer.length,
                                                itemBuilder: (ctx3,index){
                                                  var item = data.questions_answer.elementAt(index);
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
                                                                                text: "${item.tag} ${item.title}",
                                                                                style: TextStyle(color:Colors.black87)
                                                                            )
                                                                        )),
                                                                  ],
                                                                ),
                                                                StarRating(
                                                                  starCount: 6,
                                                                  allowHalfRating: false,
                                                                  rating: (item.answer?.value.toDouble())??0.0,
                                                                  onRatingChanged: (value) {
                                                                    this.setState(() {
                                                                      item.answer = Penilaian360Answers(penilaian360: data.penilaian360.uuid!, question: item.uuid!, value: value.toInt());
                                                                    });
                                                                  },
                                                                )
                                                              ]
                                                          )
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