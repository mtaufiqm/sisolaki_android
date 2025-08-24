import 'package:flutter/material.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class LeftDrawer extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  void Function(int input) updateSubMenu;

  LeftDrawer(this.authUser,this.pegawai,this.updateSubMenu);

  @override
  State<StatefulWidget> createState() {
    return LeftDrawerState();
  }

}

class LeftDrawerState extends State<LeftDrawer> {
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext ctx){
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        controller: this.scrollController,
        children: [
          UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue
              ),
              accountName: RichText(
                  text: TextSpan(
                    text: "${this.widget.pegawai.fullname??'NULL'}",
                    style: TextStyle(
                      color: Colors.white
                    )
                  )
              ),
              accountEmail: RichText(
                  text: TextSpan(
                      text: "${this.widget.pegawai.username??'NULL'}",
                      style: TextStyle(
                          color: Colors.white
                      )
                  )
              )
          ),
          ListTile(
            onTap: () {
              this.widget.updateSubMenu(0);
            },
            title: Text("Penilaian"),
          ),
          ListTile(
            onTap: () {
              this.widget.updateSubMenu(1);
            },
            title: Text("Pegawai"),
          ),
          ListTile(
              onTap: () {
                this.widget.updateSubMenu(2);
              },
            title: Text("Tim")
          ),
          ListTile(
              onTap: () {
                this.widget.updateSubMenu(3);
              },
              title: Text("User")
          ),
          ListTile(
              onTap: () {
                this.widget.updateSubMenu(4);
              },
              title: Text("Laporan")
          )
        ]
      )
    );
  }
}