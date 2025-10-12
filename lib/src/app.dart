import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rafiz_navigation/src/pages/home_page.dart';
import 'package:rafiz_navigation/src/pages/main_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: MainPage());
  }
}
