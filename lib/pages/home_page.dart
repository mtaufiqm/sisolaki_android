import 'package:flutter/material.dart';
import 'package:sisolaki/blocs/home_blocs.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/beranda/beranda_page.dart';
import 'package:sisolaki/pages/cc/penilaiancc_page.dart';
import 'package:sisolaki/pages/profile_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  User authUser;
  Pegawai pegawaiDetails;
  HomePage(this.authUser,this.pegawaiDetails);

  @override
  State<HomePage> createState() => HomeState();
}

class HomeState extends State<HomePage> {
  late HomeBlocs homeBlocs = HomeBlocs();

  @override
  void initState() {
    super.initState();
    this.homeBlocs = HomeBlocs();
  }

  void onChangeAppMenu(int index){
    if(index == this.homeBlocs.menuIndex){
      return;
    }
    this.setState(() {
      this.homeBlocs.menuIndex = index;
    });
  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      body: MultiProvider(
          providers: [
            Provider<User>(
                create: (ctx1) {
                  return this.widget.authUser;
                }
            ),
            Provider<Pegawai>(
                create: (ctx1) {
                  return this.widget.pegawaiDetails;
                }
            )
          ],
        child: IndexedStack(
            index: this.homeBlocs.menuIndex,
            children: [
              BerandaPage(),
              PenilaianCcPage(),
              ProfilePage(),
            ]
        )
      ),
      bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.black87,
          unselectedLabelStyle: TextStyle(fontSize: 12.0),
          selectedLabelStyle: TextStyle(fontSize: 15.0),
          selectedItemColor: Colors.blue,
          showUnselectedLabels: true,
          currentIndex: this.homeBlocs.menuIndex,
          onTap: (index){
            this.onChangeAppMenu(index);
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Beranda"),
            BottomNavigationBarItem(icon: Icon(Icons.fact_check),label: "Penilaian CC"),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Profile")
          ]
      )
    );
  }
}