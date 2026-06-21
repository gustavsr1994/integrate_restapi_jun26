import 'dart:io';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:integrate_restapi_jun26/data/datasource/online/user_datasource.dart';

class FormUserController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  File imageFile = File('');

  TextEditingController emailField = TextEditingController();
  TextEditingController nameField = TextEditingController();
  TextEditingController passwordField = TextEditingController();
  UserDatasource _userDatasource = UserDatasource();

  void actionCamera() async {
    var result = await ImagePicker().pickImage(source: ImageSource.camera);
    imageFile = File(result!.path);
    notifyListeners();
  }

  void actionSubmitNew(BuildContext context) async {
    Widget snackBar;
    if (formKey.currentState!.validate()) {
      var request = {
        "email": emailField.text,
        "name": nameField.text,
        "password": passwordField.text,
      };
      try {
        var result = await _userDatasource.postNewUser(request);
        if (!result.error!) {
          snackBar = AwesomeSnackbarContent(
            title: 'New User',
            message: "Success Insert",
            contentType: ContentType.success,
          );
          Navigator.pop(context, 1);
        } else {
          snackBar = AwesomeSnackbarContent(
            title: 'Failed Insert',
            message: 'Failed',
            contentType: ContentType.warning,
          );
        }
      } catch (e) {
        snackBar = AwesomeSnackbarContent(
          title: 'Failed Insert',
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
