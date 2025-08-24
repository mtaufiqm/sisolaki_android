import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/profile_blocs.dart';
import 'package:sisolaki/helper/static_env.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/pages/beranda/profile/add_report.dart';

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

  Future<void> onClickReportButton() async {
    var result = await showDialog(
        context: this.context,
        builder: (ctx) {
          return AddReport(this.userDetails,this.pegawaiDetails);
        }
    );
  }

  Future<void> onClickChangePasswordButton() async {
    try {
      var result = await this.context.push(
        "/admin_page/change_password",
        extra: {
          "user":this.userDetails,
          "pegawai":this.pegawaiDetails
        }
      );
    } catch(err){
    }
  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      appBar:AppBar(
          actions: [
            IconButton(onPressed: () async {
              await this.onClickLogout();
            }, icon: Icon(Icons.logout,color: Colors.white,size: 25.0))
          ],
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
              controller: this.profileBloc.scrollController,
              child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Column(
                      spacing: 15.0,
                      children: [
                        SizedBox(height: 5.0),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Profil",style: TextStyle(fontSize: 23.0,fontWeight: FontWeight.bold)),
                            ]
                        ),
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
                                        labelText: "NIP (18 Digit)"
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
                                        labelText: "NIP BPS (9 Digit)"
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
                        GestureDetector(
                          onTap: () async {
                            await this.onClickChangePasswordButton();
                          },
                          child: Container(
                            padding: EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              gradient: LinearGradient(colors: [
                                Colors.blue[600]??Colors.blue,
                                Colors.blue[800]??Colors.blue
                              ]),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(child: RichText(text: TextSpan(text: "Ubah Password",style: TextStyle(color: Colors.white,fontSize: 16.0))))
                              ]
                            ),
                          ),
                        ),
                        SizedBox(height: 20.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () async {
                                await this.onClickReportButton();
                              },
                              child: Card(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                        colors: [
                                          Colors.blue[400]??Colors.blue,
                                          Colors.blue[900]??Colors.blue
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(10.0))
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: RichText(
                                        text: TextSpan(
                                            text: "Berikan Kritik/Saran/Laporan",
                                            style: TextStyle(color: Colors.white)
                                        )
                                    ),
                                  ),
                                )
                              ),
                            )
                          ],
                        ),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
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