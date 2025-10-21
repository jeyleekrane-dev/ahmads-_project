import 'package:ecommerce/src/themes/customthemes/appbartheme/appbaetheme.dart';
import 'package:ecommerce/src/themes/customthemes/buttomsheettheme/bottomsheettheme.dart';
import 'package:ecommerce/src/themes/customthemes/checkbox/chechbx.dart';
import 'package:ecommerce/src/themes/customthemes/chiptheme/chiptheme.dart';
import 'package:ecommerce/src/themes/customthemes/elevatedbuttontheme/elevatedbutonteme.dart';
import 'package:ecommerce/src/themes/customthemes/outlinebutoon/outlinedbut.dart';
import 'package:ecommerce/src/themes/customthemes/textformfieldtheme/textformfieldtheme.dart';
import 'package:ecommerce/src/themes/customthemes/texttheme/jtexttheme.dart';
import 'package:flutter/material.dart';

class JAppTheme {
  JAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: JTextTheme.lightTextTheme,
    elevatedButtonTheme: JElevatedButton.lightElevatedButtonTheme,
    outlinedButtonTheme: JOutButton.lightOutlinedButtonTheme,
    bottomSheetTheme: JBottomSheetTheme.lightBottomSheetThemeData,
    appBarTheme: JAppBarTheme.lightAppBarTheme,
    checkboxTheme: JCheckedBox.lightCheckBOxTheme,
    chipTheme: JAppChipTheme.lightChipThemeData,
    inputDecorationTheme: JTextFormField.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.black,
    textTheme: JTextTheme.darkTextTheme,
    elevatedButtonTheme: JElevatedButton.darkElevatedButtonTheme,
    outlinedButtonTheme: JOutButton.darkOutlinedButtonTheme,
    bottomSheetTheme: JBottomSheetTheme.darkBottomSheetThemeData,
    appBarTheme: JAppBarTheme.darkAppBarTheme,
    checkboxTheme: JCheckedBox.darkCheckBOxTheme,
    chipTheme: JAppChipTheme.darkChipThemeData,
    inputDecorationTheme: JTextFormField.darkInputDecorationTheme,
  );
}
