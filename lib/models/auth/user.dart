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


class UserDetails {
  String username;
  String? pwd;
  bool is_active;
  List<String>? roles;
  UserDetails({
    required this.username,
    this.pwd,
    required this.is_active,
    this.roles,
  });

  UserDetails copyWith({
    String? username,
    String? pwd,
    bool? is_active,
    List<String>? roles,
  }) {
    return UserDetails(
      username: username ?? this.username,
      pwd: pwd ?? this.pwd,
      is_active: is_active ?? this.is_active,
      roles: roles ?? this.roles,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'username': username,
      'pwd': null,
      'is_active': is_active,
      'roles': roles,
    };
  }

  factory UserDetails.fromJson(Map<String, dynamic> map) {
    return UserDetails(
      username: map['username'] as String,
      pwd: map['pwd'] != null ? map['pwd'] as String : null,
      is_active: map['is_active'] as bool,
      roles: map['roles'] != null ? List<String>.from((map['roles'] as List<dynamic>).cast<String>()) : null,
    );
  }


  factory UserDetails.fromDb(Map<String, dynamic> map) {
    return UserDetails(
      username: map['username'] as String,
      pwd: map['pwd'] != null ? map['pwd'] as String : null,
      is_active: map['is_active'] as bool,
      roles: null,
    );
  }

  @override
  String toString() {
    return 'UserDetails(username: $username, pwd: $pwd, is_active: $is_active, roles: $roles)';
  }


  @override
  int get hashCode {
    return username.hashCode ^
    pwd.hashCode ^
    is_active.hashCode ^
    roles.hashCode;
  }

  bool isContain(String role){
    bool result = false;
    if(this.roles == null){
      return result;
    }
    for(String itemRoles in this.roles!){
      if(itemRoles == role){
        result = true;
      }
    }
    return result;
  }

  bool isContainOne(List<String> roles){
    bool result = false;
    if(this.roles == null){
      return result;
    }
    for(String itemRoles in this.roles!){
      for(String item in roles){
        if(itemRoles == item){
          result = true;
          return result;
        }
      }
    }
    return result;
  }
}