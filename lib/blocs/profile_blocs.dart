import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sisolaki/helper/local_storage.dart';

class ProfileBlocs {
  ScrollController scrollController = ScrollController();

  Future<void> logout() async {
    await LocalStorage.logout();
  }
}