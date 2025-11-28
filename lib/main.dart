import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:homepage/pages/slider_splash.dart';
import 'db/database_helper.dart';


void main() {
  runApp(const MyApp());
}

// Controller to manage theme mode globally using GetX
class ThemeController extends GetxController {
  var isDarkMode = false.obs;

  ThemeMode get currentTheme =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme(bool value) {
    isDarkMode.value = value;
  }
}

final themeController = ThemeController();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'HealthConnect',
          theme: ThemeData.light(useMaterial3: true),
          // global

          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: themeController.currentTheme,
          home: SliderSplashScreen(),
        ));
  }
  void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.ensureDbIsReady(); // ✅ no more error
  runApp(MyApp());
}

}
