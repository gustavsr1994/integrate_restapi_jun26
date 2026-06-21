import 'package:flutter/material.dart';
import 'package:integrate_restapi_jun26/assets/style/color_pallete.dart';
import 'package:integrate_restapi_jun26/assets/style/font_style.dart';
import 'package:integrate_restapi_jun26/assets/utils/component.dart';
import 'package:integrate_restapi_jun26/presentation/controllers/registration_controller.dart';
import 'package:provider/provider.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RegistrationController(),
      child: Scaffold(
        body: Consumer<RegistrationController>(
          builder: (context, state, _) {
            return Form(
              key: state.formKey,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 10 * context.scaleWidth),
                children: [
                  SizedBox(height: context.sizeHeight / 6),
                  fieldFormCustom('Email', state.emailField, 'Insert your email', Icons.email_outlined),
                  SizedBox(height: context.scaleWidth * 20),
                  fieldFormCustom(
                    'Password',
                    state.passwordField,
                    'Insert your password',
                    Icons.lock_outline,
                    isCensored: state.isCensored,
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
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                          child: Text(
                            'Sign Up',
                            style: fontNormal.copyWith(color: Colors.black),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                        child: Text('Do you have account? Click here for login', style: fontMedium,))
                    ],
                  ),
                ],
              ),
            );
          }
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
                    onPressed: () => null,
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
