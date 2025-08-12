import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/left_drawer.dart';

class AdminPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;

  AdminPage(this.authUser,this.pegawai);

  @override
  State<AdminPage> createState() => AdminState();
}

class AdminState extends State<AdminPage> {
  int subMenuIndex = 0;
  late Widget leftDrawer;

  @override
  void initState() {
    super.initState();
    this.leftDrawer = LeftDrawer(this.widget.authUser, this.widget.pegawai, updateSubMenu);
  }

  void updateSubMenu(int value) {
    if(this.subMenuIndex == value){
      return;
    }
    this.setState(() {
      this.subMenuIndex = value;
    });
    this.context.pop<bool>(false);
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                this.context.pop<bool>(false);
              }, 
              icon: Icon(Icons.arrow_back_ios,color: Colors.white)
          )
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
            )
        )
      ),
      drawer: this.leftDrawer,
      body: SafeArea(
          child: IndexedStack(
            index: this.subMenuIndex,
            children: [
              Scaffold(
                body: SafeArea(child: Center(child: Text("Penilaian 360"))),
              ),
              Scaffold(
                body: SafeArea(child: Center(child: Text("Pegawai Page"))),
              ),
              Scaffold(
                body: SafeArea(child: Center(child: Text("Tim Page"))),
              )
            ]
          )
      ),
    );
  }
}