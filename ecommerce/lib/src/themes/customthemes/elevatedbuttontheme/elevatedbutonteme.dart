import 'package:flutter/material.dart';

class JElevatedButton {
  JElevatedButton._();

  static ElevatedButtonThemeData lightElevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.black,
          elevation: 0,
          disabledForegroundColor: Colors.grey,
          disabledBackgroundColor: Colors.grey,
          side: BorderSide(color: Colors.blue),
          padding: EdgeInsets.symmetric(vertical: 10,),
          textStyle: const TextStyle(fontSize: 16.0,color: Colors.white,fontWeight: FontWeight.w600,),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),)
        ),
      );

  static ElevatedButtonThemeData darkElevatedButtonTheme =
  ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        disabledForegroundColor: Colors.grey,
        disabledBackgroundColor: Colors.grey,
        side: BorderSide(color: Colors.blue),
        padding: EdgeInsets.symmetric(vertical: 10,),
        textStyle: const TextStyle(fontSize: 16.0,color: Colors.white,fontWeight: FontWeight.w600,),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),)
    ),
  );
}
