class UserAllResponse {
  List<DataUser>? data;
  bool? error;
  String? message;

  UserAllResponse({this.data, this.error, this.message});

  UserAllResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <DataUser>[];
      json['data'].forEach((v) {
        data!.add(new DataUser.fromJson(v));
      });
    }
    error = json['error'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['error'] = this.error;
    data['message'] = this.message;
    return data;
  }
}

class DataUser {
  int? id;
  String? email;
  String? name;
  String? password;
  String? photo;

  DataUser({this.id, this.email, this.name, this.password, this.photo});

  DataUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    name = json['name'];
    password = json['password'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['name'] = this.name;
    data['password'] = this.password;
    data['photo'] = this.photo;
    return data;
  }
}