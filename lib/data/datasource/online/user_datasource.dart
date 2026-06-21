import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integrate_restapi_jun26/data/models/user/user_detail_response.dart';

import '../../models/user/user_all_response.dart';

class UserDatasource {
  Future<UserAllResponse> getAllUser() async {
    GetStorage storage = GetStorage();
    var token = storage.read('token');
    Dio dio = Dio(BaseOptions(headers: {'Authorization': token}));
    try {
      var response = await dio.get('http://10.0.2.2:8080/user');
      return UserAllResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw e.response!.statusCode!;
    }
  }

  Future<UserDetailResponse> getDetailUser(int id) async {
    GetStorage storage = GetStorage();
    var token = storage.read('token');
    Dio dio = Dio(BaseOptions(headers: {'Authorization': token}));
    try {
      var response = await dio.get('http://10.0.2.2:8080/user/$id');
      return UserDetailResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw e.response!.statusCode!;
    }
  }

  Future deleteUser(int id) async {
    GetStorage storage = GetStorage();
    var token = storage.read('token');
    Dio dio = Dio(BaseOptions(headers: {'Authorization': token}));
    try {
      await dio.delete('http://10.0.2.2:8080/user/$id');
    } on DioException catch (e) {
      throw e.response!.statusCode!;
    }
  }

  Future<UserDetailResponse> postNewUser(Map<String, dynamic> request) async {
    GetStorage storage = GetStorage();
    var token = storage.read('token');
    Dio dio = Dio(
      BaseOptions(
        headers: {
          'Authorization': token,
          'Content-Type': 'multipart/form-data',
        },
      ),
    );
    var formRequest = FormData.fromMap(request);
    try {
      var response = await dio.post('http://10.0.2.2:8080/user', data: formRequest);
      return UserDetailResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw e.response!.statusCode!;
    }
  }
}
