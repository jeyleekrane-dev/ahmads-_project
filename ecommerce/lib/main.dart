import 'package:ecommerce/src/features/screens/onboardingscreen/onboardingscreen.dart';
import 'package:ecommerce/src/themes/apptheme/japptheme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
void main() {
  runApp(GetMaterialApp(
    themeMode: ThemeMode.system,
    theme: JAppTheme.lightTheme,
    darkTheme:JAppTheme.darkTheme ,
    debugShowCheckedModeBanner: false,
    home: OnboardingScreen(),
  ));
}

