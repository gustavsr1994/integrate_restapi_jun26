import 'package:flutter/material.dart';
import 'package:integrate_restapi_jun26/presentation/pages/registration_page.dart';
import 'package:integrate_restapi_jun26/presentation/pages/splash_page.dart';

import 'presentation/pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context)=> SplashPage(),
        '/registration': (context) => RegistrationPage(),
        '/login': (context) => LoginPage()
      },
      initialRoute: '/',
    );
  }
}
