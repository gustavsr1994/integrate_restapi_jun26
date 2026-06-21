import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/datasource/online/auth_datasource.dart';

class LoginController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailField = TextEditingController();
  TextEditingController passwordField = TextEditingController();
  GetStorage storage = GetStorage();
  bool isCensored = true;
  AuthDatasource _authDatasource = AuthDatasource();

  void changeCensored() {
    isCensored = !isCensored;
    notifyListeners();
  }

  void actionSubmit(BuildContext context) async {
    Widget snackBar;
    if (formKey.currentState!.validate()) {
      var request = {"email": emailField.text, "password": passwordField.text};
      try {
        var result = await _authDatasource.getLogin(request);
        if (!result.error!) {
          await storage.write('token', result.token);
          Navigator.pushReplacementNamed(context, '/home');
          snackBar = AwesomeSnackbarContent(
            title: 'Login',
            message: "Success Login",
            contentType: ContentType.success,
          );
        } else {
          snackBar = AwesomeSnackbarContent(
            title: 'Failed Login',
            message: 'Failed',
            contentType: ContentType.warning,
          );
        }
      } catch (e) {
        snackBar = AwesomeSnackbarContent(
          title: 'Failed Login',
          message: e.toString(),
          contentType: ContentType.failure,
        );
      }
    } else {
      snackBar = AwesomeSnackbarContent(
        title: 'Form Not Complete',
        message: 'Check your field',
        contentType: ContentType.warning,
      );
    }
    var headerSnackbar = SnackBar(
      content: snackBar,
      backgroundColor: Colors.white,
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(headerSnackbar);
  }
}
