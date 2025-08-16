import 'package:flutter/material.dart';

class UserAdminPage extends StatefulWidget {
  @override
  State<UserAdminPage> createState() => UserAdminPageState();
}

class UserAdminPageState extends State<UserAdminPage> {
  @override
  void initState() {
    super.initState();
  }

  Future<void> onClickAddUser() async {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

              ]
            )
          )
      ),
      floatingActionButton: FloatingActionButton(
          heroTag: "add_user",
          onPressed: () async {
            await this.onClickAddUser();
          },
          child: Icon(Icons.add,color: Colors.white),
          backgroundColor: Colors.blue,
      ),
    );
  }
}