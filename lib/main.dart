import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integrate_restapi_jun26/presentation/pages/form_user_page.dart';
import 'package:integrate_restapi_jun26/presentation/pages/home_page.dart';
import 'package:integrate_restapi_jun26/presentation/pages/registration_page.dart';
import 'package:integrate_restapi_jun26/presentation/pages/splash_page.dart';

import 'presentation/pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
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
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/formUser': (context) => FormUserPage(),
        
      },
      initialRoute: '/',
    );
  }
}
