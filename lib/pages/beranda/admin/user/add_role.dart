import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sisolaki/blocs/beranda/admin/user/add_role_blocs.dart';
import 'package:sisolaki/models/auth/role.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';

class AddRole extends StatelessWidget {
  User authUser;
  Pegawai pegawai;
  UserDetails selectedUser;
  ScrollController scrollController = ScrollController();
  late Future<List<Role>> allRole;

  AddRoleBlocs blocs = AddRoleBlocs();

  AddRole(this.authUser,this.pegawai,this.selectedUser) {
    this.allRole = this.blocs.readAllRole();
  }

  Future<void> onClickInsertRole(BuildContext ctx, Role role) async {
    try {
      await this.blocs.insertNewRoleForUser(this.selectedUser.username, role);
      ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: const Text("Sukses menambahkan Role",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.green));
      ctx.pop<bool>(true);
      return;
    } catch(err){
      ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: const Text("Gagal menambahkan Role",style: TextStyle(color: Colors.white)),duration: const Duration(seconds: 2),backgroundColor: Colors.red));
      ctx.pop<bool>(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 5.0,top: 10.0),
      child: SizedBox(
          height: MediaQuery.of(context).size.height*0.5,
          width: double.maxFinite,
          child: SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Pilih Role")
                        ]
                    ),
                    SizedBox(height: 10.0),
                    FutureBuilder<List<Role>>(
                        future: this.blocs.readAllRole(),
                        builder: (ctx2,snapshot) {
                          if(snapshot.hasError || snapshot.data == null){
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 17.0,width: 17.0,child: CircularProgressIndicator(color: Colors.blue,strokeWidth: 2.0))
                              ],
                            );
                          }
                          if(snapshot.data!.length == 0){
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RichText(
                                    text: TextSpan(
                                        text: "Tidak Ada Data",
                                        style: TextStyle(color: Colors.black87,fontSize: 14.0)
                                    )
                                )
                              ],
                            );
                          }
                          return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: snapshot.data!.length,
                              itemBuilder: (ctx3,index){
                                Role item = snapshot.data!.elementAt(index);
                                return Card(
                                  margin: const EdgeInsets.symmetric(vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  color: Colors.white,
                                  clipBehavior: Clip.antiAlias,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Title + Subtitle
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(child: Text(
                                                "Role : ${item.desc}",
                                                style: TextStyle(fontSize: 14.0,color: Colors.black87)
                                            )),
                                            Flexible(
                                                child: TextButton(
                                                    onPressed: () async {
                                                      await this.onClickInsertRole(context,item);
                                                    },
                                                    child: Text("Pilih",style: TextStyle(fontSize: 13.0))
                                                )
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 5.0),
                                      ],
                                    ),
                                  ),
                                );
                              });
                        }
                    ),
                  ],
                ),
              )
          )
      ),
    );
  }
}