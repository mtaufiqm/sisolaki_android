import "package:sisolaki/models/auth/role.dart";

class User{
  String username;
  String fullname;
  List<Role> roles = [];
  String jwtToken;

  User(this.username,this.fullname,this.roles,this.jwtToken);

  bool isContainsOne(List<String> checkedRoles){
    var returnValue = false;
    for(var item in this.roles){
      for(var item2 in checkedRoles){
        if(item.desc == item2){
          return true;
        }
        continue;
      }
    }
    return returnValue;
  }

  bool isContain(String checkedRole){
    var returnValue = false;
    for(var item in this.roles){
      if(item.desc == checkedRole){
        return true;
      }
      continue;
    }
    return returnValue;
  }
}