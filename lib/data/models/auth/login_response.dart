class LoginResponse {
  bool? error;
  String? message;
  String? token;

  LoginResponse({this.error, this.message, this.token});

  LoginResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['message'] = this.message;
    data['token'] = this.token;
    return data;
  }
}