import 'package:integrate_restapi_jun26/data/models/user/user_all_response.dart';

class UserDetailResponse {
  DataUser? data;
  bool? error;
  String? message;

  UserDetailResponse({this.data, this.error, this.message});

  UserDetailResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new DataUser.fromJson(json['data']) : null;
    error = json['error'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = this.error;
    data['message'] = this.message;
    return data;
  }
}
