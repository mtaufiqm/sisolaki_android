import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/app_blocs.dart';


//this is when user first open the app
class AppPage extends StatefulWidget {
  @override
  State<AppPage> createState() => AppPageState();
}

class AppPageState extends State<AppPage> {
  late AppBlocs appBlocs;

  @override
  void initState() {
    super.initState();
    this.appBlocs = AppBlocs();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      this.checkUserFirstOpenApp();
    });
  }

  Future<void> checkUserFirstOpenApp() async {
    try {
      var result = await this.appBlocs.checkUserInLocal();
      if(result == null){
        this.context.go("/login");
        return;
      }
      var pegawaiDetails = await this.appBlocs.getPegawaiDetails(result.username);
      if(pegawaiDetails == null){
        this.context.go("/login");
      }
      Map<String,dynamic> extraData = {
        "user":result!,
        "pegawai":pegawaiDetails!
      };
      this.context.go("/home",extra: extraData);
      return;
    } catch(err){
      this.context.go("/login");
    }
  }

  @override
  Widget build(BuildContext ctx){
    return Scaffold(
      body: SafeArea(
          child: Center(
            child: SizedBox(
              height: 20.0,
              width: 20.0,
              child: CircularProgressIndicator(strokeWidth: 2.0,color: Colors.blue)
            ),
          )
      )
    );
  }
}