import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:integrate_restapi_jun26/data/models/auth/login_response.dart';
import 'package:integrate_restapi_jun26/data/models/auth/register_request.dart';
import 'package:integrate_restapi_jun26/data/models/auth/register_response.dart';

class AuthDatasource {
  Future<RegisterResponse> postRegister(RegisterRequest request) async {
    Dio dio = Dio();
    try {
      var response = await dio.post(
        'http://10.0.2.2:8080/register',
        data: request.toJson(),
      );
      return RegisterResponse.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<LoginResponse> getLogin(Map<String, dynamic> request) async {
    Dio dio = Dio();
    try {
      var response = await dio.get(
        'http://10.0.2.2:8080/login',
        queryParameters: request
      );
      return LoginResponse.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
