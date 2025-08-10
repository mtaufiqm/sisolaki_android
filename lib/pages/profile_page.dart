import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/profile_blocs.dart';
import 'package:sisolaki/helper/static_env.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => ProfilePageState();
}

class ProfilePageState extends State<ProfilePage> {
  late ProfileBlocs profileBloc;
  late User userDetails;
  late Pegawai pegawaiDetails;

  @override
  void initState(){
    super.initState();
    this.profileBloc = ProfileBlocs();
    this.userDetails = Provider.of<User>(this.context,listen: false);
    this.pegawaiDetails = Provider.of<Pegawai>(this.context,listen: false);
  }

  Future<void> onClickLogout() async {
    try{
      await this.profileBloc.logout();
      this.context.go("/login");
    } catch(e){
      print("Failed to Logout");
      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text("Failed to Logout ${e}")));
    }
  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      appBar:AppBar(
          actions: [
            IconButton(onPressed: () async {
              await this.onClickLogout();
            }, icon: Icon(Icons.logout,color: Colors.blue))
          ]
      ),
      body: SafeArea(
          child: SingleChildScrollView(
              controller: this.profileBloc.scrollController,
              child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Column(
                      spacing: 15.0,
                      children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Profile",style: TextStyle(fontSize: 23.0,fontWeight: FontWeight.bold)),
                            ]
                        ),
                        Divider(),
                        Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        prefixIcon: Icon(Icons.person),
                                        labelText: "Nama Lengkap"
                                    ),
                                    controller: TextEditingController(text:"${this.pegawaiDetails.fullname}"),
                                    readOnly: true,
                                  )
                              )
                            ]
                        ),
                        Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        prefixIcon: Icon(Icons.numbers),
                                        labelText: "NIP"
                                    ),
                                    controller: TextEditingController(text:"${this.pegawaiDetails.nip}"),
                                    readOnly: true,
                                  )
                              )
                            ]
                        ),
                        Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        prefixIcon: Icon(Icons.numbers_outlined),
                                        labelText: "NIP Lama"
                                    ),
                                    controller: TextEditingController(text:"${this.pegawaiDetails.old_nip}"),
                                    readOnly: true,
                                  )
                              )
                            ]
                        ),
                        Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                      decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.qr_code_rounded),
                                          labelText: "Username"
                                      ),
                                      controller: TextEditingController(text:"${this.pegawaiDetails.username}"),
                                      readOnly: true
                                  )
                              )
                            ]
                        ),
                        SizedBox(height: 20.0),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                  child: RichText(
                                      text: TextSpan(
                                          children: [
                                            TextSpan(
                                                text:"Version "
                                            ),
                                            TextSpan(
                                                text:"${StaticEnv.appVersion}",
                                                style: TextStyle(fontWeight: FontWeight.bold)
                                            )
                                          ],
                                          style: TextStyle(fontSize: 13.0,color: Colors.black87)
                                      )
                                  )
                              )
                            ]
                        )
                      ]
                  )
              )
          )
      ),
    );
  }
}