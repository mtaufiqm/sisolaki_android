import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/eom/eom_admin_page.dart';
import 'package:sisolaki/pages/beranda/admin/left_drawer.dart';
import 'package:sisolaki/pages/beranda/admin/pegawai/pegawai_admin_page.dart';
import 'package:sisolaki/pages/beranda/admin/report/report_admin_page.dart';
import 'package:sisolaki/pages/beranda/admin/tim/tim_admin_page.dart';
import 'package:sisolaki/pages/beranda/admin/user/user_admin_page.dart';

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
        title: RichText(text: TextSpan(text: "Admin Management Page",style: TextStyle(color: Colors.white,fontSize: 15.0))),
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
            )
        )
      ),
      drawer: this.leftDrawer,
      body: SafeArea(
          child: MultiProvider(
            providers: [
              Provider<User>.value(
                  value: this.widget.authUser
              ),
              Provider<Pegawai>.value(
                  value: this.widget.pegawai
              )
            ],
            child: IndexedStack(
                index: this.subMenuIndex,
                children: [
                  EomAdminPage(),
                  PegawaiAdminPage(),
                  TimAdminPage(),
                  UserAdminPage(),
                  ReportAdminPage()
                ]
            )
          )
      )
    );
  }
}