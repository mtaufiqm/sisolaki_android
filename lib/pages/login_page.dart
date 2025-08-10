import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/login_blocs.dart';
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
            padding: EdgeInsets.all(30.0),
            child: Center(
              child: Form(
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
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          this.showLoginButton()
                        ]
                      )
                    ]
                  )
              )
            )
          )
      )
    );
  }
}