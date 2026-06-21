import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:integrate_restapi_jun26/assets/style/color_pallete.dart';
import 'package:integrate_restapi_jun26/assets/style/font_style.dart';
import 'package:integrate_restapi_jun26/assets/utils/component.dart';
import 'package:integrate_restapi_jun26/presentation/controllers/form_user_controller.dart';
import 'package:provider/provider.dart';

class FormUserPage extends StatefulWidget {
  const FormUserPage({super.key});

  @override
  State<FormUserPage> createState() => _FormUserPageState();
}

class _FormUserPageState extends State<FormUserPage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FormUserController>(
      create: (context) => FormUserController(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Form User',
            style: fontMedium.copyWith(color: primaryColor),
          ),
        ),
        body: Consumer<FormUserController>(
          builder: (context, state, _) {
            return Form(
              key: state.formKey,
              child: ListView(
                children: [
                  fieldFormCustom(
                    'Name',
                    state.nameField,
                    'Insert your name',
                    Icons.account_circle_outlined,
                  ),
                  fieldFormCustom(
                    'Email',
                    state.emailField,
                    'Insert your email',
                    Icons.mail_outline_rounded,
                  ),
                  fieldFormCustom(
                    'Password',
                    state.passwordField,
                    'Insert your password',
                    Icons.lock_outline_rounded,
                  ),
                  state.imageFile.path != ''
                      ? Container(
                          height: context.sizeWidth / 2,
                          width: context.sizeWidth / 2,
                          child: Image.file(state.imageFile),
                        )
                      : SizedBox(),
                  ElevatedButton(
                    onPressed: () => state.actionCamera(),
                    child: Text('Camera'),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15 * context.scaleWidth,
                      vertical: 30 * context.scaleWidth,
                    ),

                    child: ElevatedButton(
                      onPressed: () => state.actionSubmitNew(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      child: Text(
                        'Submit New',
                        style: fontNormal.copyWith(color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget fieldFormCustom(
    String label,
    TextEditingController controller,
    String hint,
    IconData icon, {
    bool isCensored = false,
    VoidCallback? actionButton,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 15 * context.scaleWidth,
        vertical: 10 * context.scaleWidth,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: fontMedium.copyWith(
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextFormField(
            controller: controller,
            obscureText: isCensored,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Fill this field';
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon),
              suffixIcon: label == "Password"
                  ? IconButton(
                      onPressed: actionButton,
                      icon: Icon(
                        isCensored
                            ? Icons.visibility_off_rounded
                            : Icons.visibility,
                      ),
                    )
                  : SizedBox(),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
