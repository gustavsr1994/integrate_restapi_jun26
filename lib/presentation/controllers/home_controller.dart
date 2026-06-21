import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integrate_restapi_jun26/data/datasource/online/user_datasource.dart';

import '../../data/models/user/user_all_response.dart';

class HomeController extends ChangeNotifier {
  UserDatasource _userDatasource = UserDatasource();

  Future<List<DataUser>> fetchAllUser(BuildContext context) async {
    try {
      var result = await _userDatasource.getAllUser();
      return result.data!;
    } catch (e) {
      var codeError = e.toString();
      if (codeError == '401') {
        GetStorage storage = GetStorage();
        await storage.remove('token');
        Navigator.pushReplacementNamed(context, '/login');
      }
      throw Exception(e.toString());
    }
  }

  void actionMoveForm(BuildContext context) async {
    var result = await Navigator.pushNamed(context, '/formUser');
    if (result == 1) {
      notifyListeners();
    }
  }

  void actionDelete(int id) async {
    await _userDatasource.deleteUser(id);
    notifyListeners();
  }
}
