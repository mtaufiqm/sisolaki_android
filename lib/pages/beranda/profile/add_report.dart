import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/profile/add_report_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/report/report.dart';

class AddReport extends StatefulWidget {
  User authUser;
  Pegawai pegawai;

  AddReport(this.authUser,this.pegawai);

  @override
  State<StatefulWidget> createState() {
    return AddReportState();
  }
}

class AddReportState extends State<AddReport> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  late AddReportBlocs blocs;

  @override
  void initState() {
    super.initState();
    this.blocs = AddReportBlocs();
  }
  
  Future<void> onClickSendReport() async {
    try {
      if(!this.formState.currentState!.validate()){
        return;
      }
      String cleanedTitle = this.blocs.titleController.text.trim();
      String cleanedDesc = this.blocs.descController.text.trim();
      Report inputReport = Report(
          user: this.widget.authUser.username,
          title: cleanedTitle,
          desc: cleanedDesc
      );
      await this.blocs.insert(inputReport);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses mengirim report!",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop<bool>(true);
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal mengirim report!",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
                child: RichText(
                    text: TextSpan(
                      text: "Masukkan Kritik/Saran/Laporan",
                      style: TextStyle(color: Colors.blue[900],fontSize: 15.0)
                    )
                )
            )
          ]
        ),
      ),
      content: Container(
          height: MediaQuery.of(this.context).size.height*0.5,
          width: MediaQuery.of(this.context).size.width*0.8,
          child: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Form(
                          key: this.formState,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                          padding: EdgeInsets.all(5.0),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                            color: Colors.blue,
                                          ),
                                          child: RichText(
                                              text: TextSpan(
                                                  text: "Judul : ",
                                                  style: TextStyle(fontSize: 12,color: Colors.white)
                                              )
                                          )
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5.0),
                                  Flexible(
                                      child: TextFormField(
                                        controller: this.blocs.titleController,
                                        onTapOutside: (ev) {
                                          this.blocs.titleFocus.unfocus();
                                        },
                                        focusNode: this.blocs.titleFocus,
                                        decoration: InputDecoration(
                                          hintText: "Masukkan Judul di sini",
                                          hintStyle: TextStyle(fontSize: 13,color: Colors.black54),
                                          prefixIcon: Icon(Icons.text_format,color: Colors.black87,),
                                          border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(5.0)
                                          )
                                        ),
                                        validator: (input) {
                                          if(input == null){
                                            return "Tidak Boleh Kosong";
                                          }
                                          var cleanedInput = input!.trim();
                                          if(cleanedInput.isEmpty){
                                            return "Tidak Boleh Kosong";
                                          }
                                          if(cleanedInput.length < 8){
                                            return "Isian Terlalu Singkat";
                                          }
                                          if(cleanedInput.length > 1000){
                                            return "Isian Terlalu Panjang";
                                          }
                                          return null;
                                        },
                                      )
                                  )
                                ]
                              ),
                              SizedBox(height: 20.0),
                              Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Container(
                                            padding: EdgeInsets.all(5.0),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                              color: Colors.blue,
                                            ),
                                            child: RichText(
                                                text: TextSpan(
                                                    text: "Deskripsi : ",
                                                    style: TextStyle(fontSize: 12,color: Colors.white)
                                                )
                                            )
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 5.0),
                                    Flexible(
                                        child: TextFormField(
                                          controller: this.blocs.descController,
                                          onTapOutside: (ev) {
                                            this.blocs.descFocus.unfocus();
                                          },
                                          focusNode: this.blocs.descFocus,
                                          minLines: 5,
                                          maxLines: 10,
                                          decoration: InputDecoration(
                                              hintText: "Deskripsikan Kritik/Saran/Laporan Anda disini",
                                              hintStyle: TextStyle(fontSize: 13,color: Colors.black54),
                                              prefixIcon: Icon(Icons.list_alt,color: Colors.black87),
                                              border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(5.0)
                                              )
                                          ),
                                          validator: (input) {
                                            if(input == null){
                                              return "Tidak Boleh Kosong";
                                            }
                                            var cleanedInput = input!.trim();
                                            if(cleanedInput.isEmpty){
                                              return "Tidak Boleh Kosong";
                                            }
                                            if(cleanedInput.length < 8){
                                              return "Isian Terlalu Singkat";
                                            }
                                            if(cleanedInput.length > 1000){
                                              return "Isian Terlalu Panjang";
                                            }
                                            return null;
                                          },
                                        )
                                    )
                                  ]
                              )
                            ]
                          )
                      )
                    ]
                  )
              )
          )
      ),
      actions: [
        Row(
          spacing: 10.0,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
                onPressed: () async {
                  this.context.pop<bool>(false);
                },
                child: Text("Batal",style: TextStyle(color: Colors.white)),
                style: TextButton.styleFrom(backgroundColor: Colors.black87),
            ),
            TextButton(
              onPressed: () async {
                await this.onClickSendReport();
              },
              child: Text("Kirim",style: TextStyle(color: Colors.white)),
              style: TextButton.styleFrom(backgroundColor: Colors.blue),
            )
          ]
        )
      ]
    );
  }
}