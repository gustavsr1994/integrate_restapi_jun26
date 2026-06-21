import 'package:flutter/material.dart';
import 'package:integrate_restapi_jun26/assets/utils/component.dart';
import 'package:provider/provider.dart';

import '../../assets/style/color_pallete.dart';
import '../../assets/style/font_style.dart';
import '../controllers/login_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LoginController(),
      child: Scaffold(
        body: Consumer<LoginController>(
          builder: (context, state, _) {
            return Form(
              key: state.formKey,
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: 10 * context.scaleWidth,
                ),
                children: [
                  Text("Welcome to User Storage", style: fontLargeXtra),
                  SizedBox(height: context.sizeHeight / 6),
                  fieldFormCustom(
                    'Email',
                    state.emailField,
                    'Insert your email',
                    Icons.email_outlined,
                  ),
                  SizedBox(height: context.scaleWidth * 20),
                  fieldFormCustom(
                    'Password',
                    state.passwordField,
                    'Insert your password',
                    Icons.lock_outline,
                    isCensored: state.isCensored,
                    actionButton: () => state.changeCensored(),
                  ),
                  SizedBox(height: context.scaleWidth * 40),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: context.sizeWidth,
                        child: ElevatedButton(
                          onPressed: () => state.actionSubmit(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                          ),
                          child: Text(
                            'Login',
                            style: fontNormal.copyWith(color: Colors.black),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pushReplacementNamed(
                          context,
                          '/registration',
                        ),
                        child: Text(
                          'Do you haven`t account? Click here for registration',
                          textAlign: TextAlign.right,
                          style: fontNormal,
                        ),
                      ),
                    ],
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
    return Column(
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
    );
  }
}
