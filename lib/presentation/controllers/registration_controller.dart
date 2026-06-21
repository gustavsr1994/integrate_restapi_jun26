import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:integrate_restapi_jun26/data/datasource/online/auth_datasource.dart';
import 'package:integrate_restapi_jun26/data/models/auth/register_request.dart';

class RegistrationController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailField = TextEditingController();
  TextEditingController passwordField = TextEditingController();

  bool isCensored = true;
  AuthDatasource _authDatasource = AuthDatasource();

  void changeCensored() {
    isCensored = !isCensored;
    notifyListeners();
  }

  void actionSubmit(BuildContext context) async {
    Widget snackBar;
    if (formKey.currentState!.validate()) {
      var request = RegisterRequest(
        email: emailField.text,
        password: passwordField.text,
      );
      try {
        var result = await _authDatasource.postRegister(request);
        if (!result.error!) {
          
         snackBar = AwesomeSnackbarContent(
            title: 'Registration',
            message: "Success Registration",
            contentType: ContentType.success,
          );
        } else {
        snackBar =  AwesomeSnackbarContent(
            title: 'Failed Registration',
            message: 'Failed',
            contentType: ContentType.warning,
          );
        }
      } catch (e) {
       snackBar = AwesomeSnackbarContent(
          title: 'Failed Registration',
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
    var headerSnackbar = SnackBar(content: snackBar, backgroundColor: Colors.white,);
    ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(headerSnackbar);

  }
}
