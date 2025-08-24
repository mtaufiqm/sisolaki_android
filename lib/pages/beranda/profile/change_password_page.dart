import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/profile/change_password_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class ChangePasswordPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;

  ChangePasswordPage(this.authUser,this.pegawai);


  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return ChangePasswordState();
  }
}

class ChangePasswordState extends State<ChangePasswordPage> {
  late ChangePasswordBlocs blocs;

  @override
  void initState() {
    super.initState();
    this.blocs = ChangePasswordBlocs();
  }

  Future<void> onClickChangePasswordButton() async {
    try {
      if(!this.blocs.formState.currentState!.validate()){
        return;
      }
      String cleanedPassword = this.blocs.passwordController.text.trim();
      UserDetails newUserDetails = UserDetails(
          username: this.widget.authUser.username,
          is_active: true,
          pwd: cleanedPassword
      );
      await this.blocs.changePasswordOnlyByUsername(this.widget.authUser.username, newUserDetails);
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Sukses Ubah Password",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.green));
      this.context.pop<bool>(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal Ubah Password ${err}",style: TextStyle(color: Colors.white)),duration: Duration(seconds: 2),backgroundColor: Colors.red));
      return;
    }
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
          leading:  IconButton(
              onPressed: () async {
                this.context.pop<bool>(false);
              },
              icon: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white),
              style: IconButton.styleFrom(backgroundColor: Colors.transparent),
          ),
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
          )
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Card(
              elevation: 5.0,
              shadowColor: Colors.blue,
              color: Colors.white,
              margin: EdgeInsets.only(left: 10.0,right: 10.0,top: 30.0,bottom: 20.0),
              child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Form(
                    key: this.blocs.formState,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10.0,
                      children: [
                        SizedBox(height: 10.0),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                  padding: EdgeInsets.only(left: 15.0,top: 5.0,bottom: 5.0,right: 15.0),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                      Colors.blue[500]??Colors.blue,
                                      Colors.blue[900]??Colors.blue
                                    ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight
                                    ),
                                    borderRadius: BorderRadius.circular(10.0)
                                  ),
                                  child: Text("Ubah Password",style: TextStyle(fontSize: 17.0,color: Colors.white))),
                            ]
                        ),
                        SizedBox(height: 10.0),
                        Column(
                          spacing: 10.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                      color: Colors.blue,
                                    ),
                                    child: RichText(
                                        text: const TextSpan(
                                            text: "Masukkan Password",
                                            style: TextStyle(fontSize: 15,color: Colors.white)
                                        )
                                    )
                                )
                              ],
                            ),
                            Row(
                                children: [
                                  Expanded(
                                      child: TextFormField(
                                        validator: (input) {
                                          if(input == null){
                                            return "Input Tidak Boleh Kosong";
                                          }
                                          var cleanedInput = input!.trim();
                                          if(cleanedInput.isEmpty){
                                            return "Input tidak boleh kosong";
                                          }
                                          if(cleanedInput.length < 8) {
                                            return "Password minimimal 8 Karakter";
                                          }
                                          if(cleanedInput.contains(" ")){
                                            return "Password tidak boleh mengandung whitespace";
                                          }
                                          if(!cleanedInput.contains(RegExp("[0-9]"))){
                                            return "Password paling tidak mengandung Numeric";
                                          }
                                          return null;
                                        },
                                        controller: this.blocs.passwordController,
                                        focusNode: this.blocs.passwordNode,
                                        onTapOutside: (ev) async {
                                          this.blocs.passwordNode.unfocus();
                                        },
                                        decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.password,color: Colors.black87),
                                            border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10.0)
                                            )
                                        ),
                                      )
                                  )
                                ]
                            )
                          ]
                        ),
                        SizedBox(height: 5.0),
                        Column(
                          spacing: 10.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                    padding: const EdgeInsets.all(5.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                      color: Colors.blue,
                                    ),
                                    child: RichText(
                                        text: const TextSpan(
                                            text: "Masukkan Ulang Password",
                                            style: TextStyle(fontSize: 15,color: Colors.white)
                                        )
                                    )
                                ),
                              ],
                            ),
                            Row(
                                children: [
                                  Expanded(
                                      child: TextFormField(
                                        validator: (input) {
                                          if(input == null){
                                            return "Input Tidak Boleh Kosong";
                                          }
                                          var cleanedInput = input!.trim();
                                          if(cleanedInput.isEmpty){
                                            return "Input tidak boleh kosong";
                                          }
                                          var passCleanedInput = this.blocs.passwordController.text.trim();
                                          if(cleanedInput != passCleanedInput){
                                            return "Password berbeda, Masukkan Ulang Password";
                                          }
                                        },
                                        controller: this.blocs.password2Controller,
                                        focusNode: this.blocs.password1Node,
                                        onTapOutside: (ev) async {
                                          this.blocs.password1Node.unfocus();
                                        },
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.password,color: Colors.black87),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10.0)
                                          )
                                        ),
                                      )
                                  )
                                ]
                            ),
                            SizedBox(height: 10.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton.icon(
                                    onPressed: () async {
                                      await this.onClickChangePasswordButton();
                                    },
                                    label: Text("Ubah",style: TextStyle(color: Colors.white)),
                                    style: TextButton.styleFrom(backgroundColor: Colors.green),
                                )
                              ]
                            )
                          ],
                        )
                      ]
                    ),
                  )
              ),
            ),
          )
      ),
    );
  }
}