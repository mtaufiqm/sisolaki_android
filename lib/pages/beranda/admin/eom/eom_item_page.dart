import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/admin/eom/detail_sub_menu.dart';

class EomItemPage extends StatefulWidget {
  User authUser;
  Pegawai pegawai;
  EomPenilaian penilaian;

  EomItemPage(this.authUser,this.pegawai,this.penilaian);

  @override
  State<EomItemPage> createState() => EomItemState();
}

class EomItemState extends State<EomItemPage> with SingleTickerProviderStateMixin{
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.tabController = TabController(length: 3, vsync: this);
  }



  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () async {
              this.context.pop(false);
            },
            icon: Icon(Icons.arrow_back_ios_rounded,color: Colors.black87),
            style: IconButton.styleFrom(backgroundColor: Colors.white),
        ),
      ),
      body: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              TabBar(
                  controller: this.tabController,
                  tabs: [
                    Tab(
                      child: const Text("Details"),
                    ),
                    Tab(
                      child: const Text("Vote"),
                    ),
                    Tab(
                      child: const Text("Penilaian 360"),
                    )
                  ]
              ),
              Expanded(
                  child: TabBarView(
                      controller: this.tabController,
                      children: [
                        DetailSubMenu(this.widget.authUser,this.widget.pegawai,this.widget.penilaian),
                        Container(
                          child: Center(
                              child: const Text("Vote Sub Page")
                          ),
                        ),
                        Container(
                          child: Center(
                              child: const Text("Penilaian 360 Sub Page")
                          ),
                        ),
                      ]
                  )
              )
            ]
          )
      ),
    );
  }
}