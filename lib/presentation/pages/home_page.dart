import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integrate_restapi_jun26/assets/style/font_style.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String token = '';
  @override
  void initState() {
    super.initState();
    loadInitialData();
  }

  void loadInitialData() {
    GetStorage storage = GetStorage();
    token = storage.read('token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Token: $token', style: fontMedium,)));
  }
}
