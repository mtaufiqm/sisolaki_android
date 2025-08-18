import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/login_blocs.dart';
import 'package:sisolaki/helper/static_env.dart';
import 'package:sisolaki/models/auth/user.dart';

class LoginPage extends StatefulWidget {
  LoginPage();


  @override
  State<LoginPage> createState() => LoginState();
}


class LoginState extends State<LoginPage> {
  late LoginBlocs loginBlocs;
  bool isLogin = false;

  @override
  void initState(){
    super.initState();
    this.loginBlocs = LoginBlocs();
  }

  Future<void> onLoginButtonClick() async {
    this.setState(() {
      this.isLogin = true;
    });

    var resultLogin = await this.loginBlocs.login();

    //if fail login
    if(resultLogin == null){
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Gagal Login",style: TextStyle(color: Colors.white)),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
      this.setState(() {
        this.isLogin = false;
      });
      return;
    }

    var pegawai = await this.loginBlocs.getPegawaiDetails(resultLogin!.username);
    if(pegawai == null) {
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Data Anda Tidak Ditemukan, Gagal Login",style: TextStyle(color: Colors.white)),backgroundColor: Colors.red,duration: Duration(seconds: 2)));
      this.setState(() {
        this.isLogin = false;
      });
      return;
    }

    //if success login and get pegawai details
    ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Login Success",style: TextStyle(color: Colors.white)),backgroundColor: Colors.green,duration: Duration(seconds: 2)));
    this.setState(() {
      this.isLogin = false;
    });
    Map<String,dynamic> extraData = {
      "user":resultLogin!,
      "pegawai":pegawai!
    };
    this.context.go("/home",extra: extraData);
  }

  Widget showLoginButton() {
    if(!this.isLogin) {
      return TextButton.icon(
        onPressed: () async {
          await this.onLoginButtonClick();
        },
        label: Text("Login",style: TextStyle(color: Colors.white)),
        style: TextButton.styleFrom(backgroundColor: Colors.blue),
        icon: Icon(Icons.login,color: Colors.white)
      );
    }
    return TextButton.icon(
      onPressed: null,
      label: Text("Login",style: TextStyle(color: Colors.white)),
      style: TextButton.styleFrom(backgroundColor: Colors.blue),
      icon: SizedBox(
        height: 15.0,
        width: 15.0,
        child: CircularProgressIndicator(strokeWidth: 2.0,color: Colors.white)
    )
    );
  }


  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child: Container(
            width: double.maxFinite,
            height: double.maxFinite,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.green,
                    Colors.orange
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter
              )
            ),
            padding: EdgeInsets.all(15.0),
            child: Center(
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0,right: 15.0,bottom: 20.0,top: 20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 50.0,
                            width: 50.0,
                            child: Image.asset("assets/images/LogoBPS.png",fit: BoxFit.contain)
                          ),
                          SizedBox(width: 10.0),
                          Flexible(
                              child: RichText(
                                  text: TextSpan(
                                      children: [
                                        TextSpan(
                                            text: "SISOLAKI",
                                            style: TextStyle(
                                                color: Colors.blue,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20.0
                                            )
                                        ),
                                        TextSpan(
                                            text: "\n"
                                        ),
                                        TextSpan(
                                            text: "BPS Sulawesi Selatan",
                                            style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: 17.0
                                            )
                                        )
                                      ]
                                  )
                              )
                          )
                        ]
                      ),
                      SizedBox(height: 20.0),
                      Form(
                          child: Column(
                              spacing: 20.0,
                              mainAxisSize: MainAxisSize.min ,
                              children: [
                                TextFormField(
                                    focusNode: this.loginBlocs.focusNodeUsername,
                                    onTapOutside: (event){
                                      this.loginBlocs.focusNodeUsername.unfocus();
                                    },
                                    controller: this.loginBlocs.usernameTextController,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        label: Text("Username"),
                                        prefixIcon: Icon(Icons.account_box_rounded)
                                    )
                                ),
                                TextFormField(
                                  focusNode: this.loginBlocs.focusNodePassword,
                                  onTapOutside: (event) {
                                    this.loginBlocs.focusNodePassword.unfocus();
                                  },
                                  controller: this.loginBlocs.passwordTextController,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      label: Text("Password"),
                                      prefixIcon: Icon(Icons.password),
                                      suffixIcon: IconButton(onPressed: () {
                                        this.setState(() {
                                          this.loginBlocs.obscurePassword = !this.loginBlocs.obscurePassword;
                                        });
                                      }, icon: this.loginBlocs.obscurePassword == true? Icon(Icons.password):Icon(Icons.remove_red_eye))
                                  ),
                                  obscureText: this.loginBlocs.obscurePassword,
                                  onFieldSubmitted: (input) async {
                                    await this.onLoginButtonClick();
                                  },
                                ),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      this.showLoginButton()
                                    ]
                                )
                              ]
                          )
                      ),
                      SizedBox(height: 15.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                              child: RichText(
                                  text: TextSpan(
                                    text: "version ${StaticEnv.appVersion}",
                                    style: TextStyle(fontSize: 13,color: Colors.black54)
                                  ),
                              )
                          )
                        ],
                      )
                    ]
                  ),
                ),
              )
            )
          )
      )
    );
  }
}