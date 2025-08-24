import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/tim/add_tim_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';

class AddTim extends StatefulWidget {
  User authUser;
  Pegawai pegawai;

  AddTim(this.authUser,this.pegawai);

  @override
  State<StatefulWidget> createState() {
    return AddTimState();
  }
}

class AddTimState extends State<AddTim> {
  late AddTimBlocs blocs;

  @override
  void initState() {
    super.initState();
    this.blocs = AddTimBlocs();
  }

  Future<void> onClickSubmitButton() async {
    try {
      if(!this.blocs.formState.currentState!.validate()){
        return;
      }
      String cleanedTitle = this.blocs.titleController.text.trim();
      String cleanedDesc = this.blocs.descController.text.trim();
      Tim newTim = Tim(title: cleanedTitle, desc: cleanedDesc);
      await this.blocs.insertTim(newTim);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: const Text("Sukses menambah tim baru",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal menambahkan tim ${err}",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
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
                text: "Input Tim",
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
          child: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(),
                        SizedBox(height: 20.0),
                        Form(
                            key: this.blocs.formState,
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
                                                        text: "Nama Tim : ",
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
                                                  hintText: "Masukkan nama tim (tanpa prefix tim)",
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
                                                if(cleanedInput.length < 4){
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
                                                        text: "Deskripsi Tim : ",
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
                                              minLines: 3,
                                              maxLines: 5,
                                              decoration: InputDecoration(
                                                  hintText: "Deskripsi Tim",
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
                                                if(cleanedInput.length < 6){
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
      floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await this.onClickSubmitButton();
          },
          child: Icon(Icons.add,color: Colors.white),
          backgroundColor: Colors.blue,
      ),
    );
  }
}